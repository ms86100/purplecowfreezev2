import React, { useState, useEffect } from 'react';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Button } from '@/components/ui/button';
import { Badge } from '@/components/ui/badge';
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs';
import { Dialog, DialogContent, DialogDescription, DialogHeader, DialogTitle } from '@/components/ui/dialog';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '@/components/ui/select';
import { AlertDialog, AlertDialogAction, AlertDialogCancel, AlertDialogContent, AlertDialogDescription, AlertDialogFooter, AlertDialogHeader, AlertDialogTitle, AlertDialogTrigger } from '@/components/ui/alert-dialog';
import { Plus, Users, Calendar, Target, Edit2, Trash2 } from 'lucide-react';
import { useToast } from '@/hooks/use-toast';
import { apiClient } from '@/services/api';
import { TeamCreationDialog } from './capacity/TeamCreationDialog';
import { IterationCreationDialog } from './capacity/IterationCreationDialog';
import { AvailabilityMatrix } from './capacity/AvailabilityMatrix';
import { AvailabilityView } from './capacity/AvailabilityView';
import { EnhancedTeamCapacityAnalytics } from './capacity/EnhancedTeamCapacityAnalytics';
import { TeamCapacityTrackerDialog } from './capacity/TeamCapacityTrackerDialog';

interface TeamMember {
  id: string;
  member_name: string;
  role: string;
  work_mode: string;
  default_availability_percent: number;
  stakeholder_id?: string;
}

interface Team {
  id: string;
  name: string;
  description?: string;
  project_id: string;
  created_at: string;
  member_count?: number;
  members?: TeamMember[];
}

interface Iteration {
  id: string;
  name: string;
  type: 'iteration' | 'sprint' | 'cycle' | 'capacity_tracker';
  project_id: string;
  team_id: string;
  team_name?: string;
  start_date: string;
  end_date: string;
  weeks_count: number;
  created_at: string;
}

interface TeamCapacityModuleProps {
  projectId: string;
}

export const TeamCapacityModule: React.FC<TeamCapacityModuleProps> = ({ projectId }) => {
  const [teams, setTeams] = useState<Team[]>([]);
  const [iterations, setIterations] = useState<Iteration[]>([]);
  const [loading, setLoading] = useState(false);
  const [selectedIteration, setSelectedIteration] = useState<Iteration | null>(null);
  const [teamDialogOpen, setTeamDialogOpen] = useState(false);
  const [iterationDialogOpen, setIterationDialogOpen] = useState(false);
  const [trackerDialogOpen, setTrackerDialogOpen] = useState(false);
  const [newlyCreatedTeamId, setNewlyCreatedTeamId] = useState<string | null>(null);
  const [deleteConfirmOpen, setDeleteConfirmOpen] = useState(false);
  const [teamToDelete, setTeamToDelete] = useState<Team | null>(null);
  const [iterationDeleteConfirmOpen, setIterationDeleteConfirmOpen] = useState(false);
  const [iterationToDelete, setIterationToDelete] = useState<Iteration | null>(null);
  
  // Team member management state
  const [showTeamMemberDialog, setShowTeamMemberDialog] = useState(false);
  const [editingTeamMember, setEditingTeamMember] = useState<TeamMember | null>(null);
  const [selectedTeamId, setSelectedTeamId] = useState<string>('');
  const [teamMemberForm, setTeamMemberForm] = useState({
    display_name: '',
    role: '',
    email: '',
    work_mode: 'office'
  });
  
  const { toast } = useToast();

  useEffect(() => {
    fetchTeams();
  }, [projectId]);

  useEffect(() => {
    if (teams.length > 0) {
      fetchIterations();
    }
  }, [projectId, teams]);

  const fetchTeams = async () => {
    try {
      setLoading(true);
      const response = await apiClient.getTeams(projectId);
      if (response.success) {
        const teams = response.data || [];
        
        // Fetch team members for each team dynamically
        const teamsWithMembers = await Promise.all(
          teams.map(async (team: Team) => {
            try {
              const membersResponse = await fetch(`/api/teams/${team.id}/members`);
              if (membersResponse.ok) {
                const membersData = await membersResponse.json();
                return {
                  ...team,
                  members: membersData.success ? membersData.data : [],
                  member_count: membersData.success ? membersData.data.length : 0
                };
              }
              return {
                ...team,
                members: [],
                member_count: 0
              };
            } catch (error) {
              console.error(`Error fetching members for team ${team.id}:`, error);
              return {
                ...team,
                members: [],
                member_count: 0
              };
            }
          })
        );
        
        setTeams(teamsWithMembers);
      } else {
        console.error('Failed to fetch teams:', response.error);
        toast({ title: 'Error', description: 'Failed to fetch teams', variant: 'destructive' });
      }
    } catch (error) {
      console.error('Error fetching teams:', error);
      toast({ title: 'Error', description: 'Failed to fetch teams', variant: 'destructive' });
    } finally {
      setLoading(false);
    }
  };

  const fetchIterations = async () => {
    try {
      const response = await apiClient.getIterations(projectId);
      if (response.success) {
        
        // Map team names from teams array to iterations
        const iterationsWithTeams = (response.data || []).map((iteration: any) => {
          const team = teams.find(t => t.id === iteration.team_id || t.id === iteration.teamId);
          return {
            ...iteration,
            team_name: team?.name || iteration.team_name || 'No team assigned'
          };
        });
        
        setIterations(iterationsWithTeams);
      }
    } catch (error) {
      console.error('Error fetching iterations:', error);
      toast({ title: 'Error', description: 'Failed to fetch iterations', variant: 'destructive' });
    }
  };

  const handleTeamCreated = (teamId: string) => {
    setNewlyCreatedTeamId(teamId);
    // Refresh teams list immediately to show the new team
    setTimeout(() => fetchTeams(), 500); // Small delay to ensure backend has processed
    setTeamDialogOpen(false);
    setIterationDialogOpen(true);
    toast({ title: 'Success', description: 'Team created. Create an iteration to start capacity planning.' });
  };

  const handleIterationCreated = (iteration: Iteration) => {
    
    fetchIterations();
    setIterationDialogOpen(false);
    // Mark as real iteration so AvailabilityMatrix can save
    const realIter: Iteration = {
      ...iteration,
      // @ts-ignore add flags for matrix logic
      hasRealIteration: true,
      // @ts-ignore
      realIterationId: iteration.id,
    } as any;
    setSelectedIteration(realIter);
    // Don't show the toast yet, wait for matrix to load
  };

  const handleEditTeam = (team: Team) => {
    // TODO: Implement team editing
    toast({ title: 'Info', description: 'Team editing feature coming soon' });
  };

  const handleDeleteTeam = (team: Team) => {
    setTeamToDelete(team);
    setDeleteConfirmOpen(true);
  };

  const confirmDeleteTeam = async () => {
    if (!teamToDelete) return;
    
    try {
      const response = await apiClient.deleteTeam(teamToDelete.id);
      if (response.success) {
        await fetchTeams(); // Refresh teams list
        toast({ title: 'Success', description: 'Team deleted successfully' });
      } else {
        throw new Error(response.error || 'Failed to delete team');
      }
    } catch (error) {
      console.error('Error deleting team:', error);
      toast({ title: 'Error', description: 'Failed to delete team', variant: 'destructive' });
    } finally {
      setDeleteConfirmOpen(false);
      setTeamToDelete(null);
    }
  };

  const handleDeleteIteration = (iteration: Iteration) => {
    setIterationToDelete(iteration);
    setIterationDeleteConfirmOpen(true);
  };

  const confirmDeleteIteration = async () => {
    if (!iterationToDelete) return;
    
    try {
      const response = await apiClient.deleteCapacityIteration(projectId, iterationToDelete.id);
      if (response.success) {
        await fetchIterations(); // Refresh iterations list
        toast({ title: 'Success', description: 'Iteration deleted successfully' });
      } else {
        throw new Error(response.error || 'Failed to delete iteration');
      }
    } catch (error) {
      console.error('Error deleting iteration:', error);
      toast({ title: 'Error', description: 'Failed to delete iteration', variant: 'destructive' });
    } finally {
      setIterationDeleteConfirmOpen(false);
      setIterationToDelete(null);
    }
  };

  // Team member management functions
  const resetTeamMemberForm = () => {
    setTeamMemberForm({
      display_name: '',
      role: '',
      email: '',
      work_mode: 'office'
    });
  };

  const openAddTeamMember = (teamId: string) => {
    setSelectedTeamId(teamId);
    setEditingTeamMember(null);
    resetTeamMemberForm();
    setShowTeamMemberDialog(true);
  };

  const openEditTeamMember = (teamId: string, member: TeamMember) => {
    setSelectedTeamId(teamId);
    setEditingTeamMember(member);
    setTeamMemberForm({
      display_name: member.member_name,
      role: member.role,
      email: member.stakeholder_id || '',
      work_mode: member.work_mode
    });
    setShowTeamMemberDialog(true);
  };

  const handleAddTeamMember = async (e: React.FormEvent) => {
    e.preventDefault();
    
    try {
      const memberData = {
        team_id: selectedTeamId,
        display_name: teamMemberForm.display_name,
        role: teamMemberForm.role,
        email: teamMemberForm.email,
        work_mode: teamMemberForm.work_mode
      };

      const response = await fetch(`/api/teams/${selectedTeamId}/members`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify(memberData)
      });

      const data = await response.json();
      if (!response.ok) {
        throw new Error(data.error || 'Failed to add team member');
      }

      toast({
        title: "Member Added",
        description: `${teamMemberForm.display_name} has been added to the team successfully.`,
      });

      setShowTeamMemberDialog(false);
      resetTeamMemberForm();
      fetchTeams(); // Refresh teams data
    } catch (error) {
      console.error('Error adding team member:', error);
      toast({
        title: "Error",
        description: `Failed to add team member: ${error}`,
        variant: "destructive"
      });
    }
  };

  const handleEditTeamMember = async (e: React.FormEvent) => {
    e.preventDefault();
    
    if (!editingTeamMember) return;

    try {
      const memberData = {
        display_name: teamMemberForm.display_name,
        role: teamMemberForm.role,
        email: teamMemberForm.email,
        work_mode: teamMemberForm.work_mode
      };

      const response = await fetch(`/api/teams/${selectedTeamId}/members/${editingTeamMember.id}`, {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify(memberData)
      });

      const data = await response.json();
      if (!response.ok) {
        throw new Error(data.error || 'Failed to update team member');
      }

      toast({
        title: "Member Updated",
        description: `${teamMemberForm.display_name} has been updated successfully.`,
      });

      setShowTeamMemberDialog(false);
      resetTeamMemberForm();
      setEditingTeamMember(null);
      fetchTeams(); // Refresh teams data
    } catch (error) {
      console.error('Error updating team member:', error);
      toast({
        title: "Error",
        description: `Failed to update team member: ${error}`,
        variant: "destructive"
      });
    }
  };

  const handleDeleteTeamMember = async (teamId: string, memberId: string, memberName: string) => {
    try {
      const response = await fetch(`/api/teams/${teamId}/members/${memberId}`, {
        method: 'DELETE'
      });

      const data = await response.json();
      if (!response.ok) {
        throw new Error(data.error || 'Failed to remove team member');
      }

      toast({
        title: "Member Removed",
        description: `${memberName} has been removed from the team.`,
      });

      fetchTeams(); // Refresh teams data
    } catch (error) {
      console.error('Error removing team member:', error);
      toast({
        title: "Error",
        description: `Failed to remove team member: ${error}`,
        variant: "destructive"
      });
    }
  };

  const handleViewAvailability = (iteration: Iteration) => {
    
    // Set to view-only mode with read-only flag
    const viewIteration = {
      ...iteration,
      // @ts-ignore flag as real for matrix with view mode
      hasRealIteration: true,
      // @ts-ignore
      realIterationId: iteration.id,
      // @ts-ignore
      viewMode: true
    };
    
    setSelectedIteration(viewIteration);
  };

  const handleEditAvailability = (iteration: Iteration) => {
    
    // Set to edit mode (full AvailabilityMatrix)
    const editIteration = {
      ...iteration,
      // @ts-ignore flag as real for matrix
      hasRealIteration: true,
      // @ts-ignore
      realIterationId: iteration.id,
      // @ts-ignore
      viewMode: false
    };
    
    setSelectedIteration(editIteration);
  };

  const openIterationMatrix = (iteration: Iteration) => {
    setSelectedIteration(iteration);
  };

  if (selectedIteration) {
    
    return (
      <AvailabilityMatrix
        iteration={selectedIteration}
        onBack={() => setSelectedIteration(null)}
        onUpdate={() => {
          fetchIterations();
          setSelectedIteration(null);
        }}
      />
    );
  }

  return (
    <div className="space-y-6 p-6">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-bold">Team Capacity Management</h1>
          <p className="text-muted-foreground">
            Create teams, plan iterations, and track weekly availability
          </p>
        </div>
      </div>

      <Tabs defaultValue="teams" className="space-y-6">
        <TabsList>
          <TabsTrigger value="teams">Teams</TabsTrigger>
          <TabsTrigger value="iterations">Iterations</TabsTrigger>
          <TabsTrigger value="analytics">Analytics</TabsTrigger>
        </TabsList>

        <TabsContent value="teams" className="space-y-6">
          <Card>
            <CardHeader className="flex flex-row items-center justify-between">
              <div>
                <CardTitle className="flex items-center gap-2">
                  <Users className="h-5 w-5" />
                  Teams
                </CardTitle>
                <p className="text-sm text-muted-foreground">
                  Create and manage project teams
                </p>
              </div>
              <div className="flex gap-2">
                <Button onClick={() => setTeamDialogOpen(true)}>
                  <Plus className="h-4 w-4 mr-2" />
                  Create Team
                </Button>
                <Button 
                  variant="secondary"
                  onClick={() => setTrackerDialogOpen(true)}
                  disabled={teams.length === 0}
                >
                  <Target className="h-4 w-4 mr-2" />
                  Create Team Capacity Tracker
                </Button>
              </div>
            </CardHeader>
            <CardContent>
              {teams.length === 0 ? (
                <div className="text-center py-8">
                  <Users className="h-12 w-12 mx-auto text-muted-foreground mb-4" />
                  <h3 className="text-lg font-semibold mb-2">No teams yet</h3>
                  <p className="text-muted-foreground mb-4">
                    Create your first team to start capacity planning
                  </p>
                  <Button onClick={() => setTeamDialogOpen(true)}>
                    <Plus className="h-4 w-4 mr-2" />
                    Create Team
                  </Button>
                </div>
              ) : (
                <div className="space-y-4">
                  {teams.map((team) => (
                    <Card key={team.id} className="p-6">
                      <div className="flex items-center justify-between mb-4">
                        <div>
                          <h3 className="text-lg font-semibold">{team.name}</h3>
                          {team.description && (
                            <p className="text-sm text-muted-foreground">{team.description}</p>
                          )}
                        </div>
                        <div className="flex items-center gap-2">
                          <Badge variant="outline">{team.member_count || 0} members</Badge>
                          <Button 
                            variant="outline" 
                            size="sm"
                            onClick={() => openAddTeamMember(team.id)}
                          >
                            <Plus className="h-4 w-4 mr-2" />
                            Add Member
                          </Button>
                        </div>
                      </div>
                      
                      {/* Team Members List */}
                      {(team.members || []).length > 0 ? (
                        <div className="grid gap-3 mb-4">
                          {(team.members || []).map(member => (
                            <Card key={member.id} className="p-3">
                              <div className="flex items-center justify-between">
                                <div>
                                  <h4 className="font-medium">{member.member_name}</h4>
                                  <div className="flex items-center gap-2 text-sm text-muted-foreground">
                                    <span>{member.role}</span>
                                    <Badge variant="outline">{member.work_mode}</Badge>
                                  </div>
                                </div>
                                <div className="flex items-center gap-2">
                                  <div className="text-right mr-3">
                                    <div className="font-medium">{member.default_availability_percent}%</div>
                                    <p className="text-sm text-muted-foreground">availability</p>
                                  </div>
                                  <div className="flex gap-1">
                                    <Button
                                      variant="outline"
                                      size="sm"
                                      onClick={() => openEditTeamMember(team.id, member)}
                                    >
                                      <Edit2 className="h-4 w-4" />
                                    </Button>
                                    <AlertDialog>
                                      <AlertDialogTrigger asChild>
                                        <Button variant="outline" size="sm">
                                          <Trash2 className="h-4 w-4" />
                                        </Button>
                                      </AlertDialogTrigger>
                                      <AlertDialogContent>
                                        <AlertDialogHeader>
                                          <AlertDialogTitle>Remove Team Member</AlertDialogTitle>
                                          <AlertDialogDescription>
                                            Are you sure you want to remove {member.member_name} from the team? This action cannot be undone.
                                          </AlertDialogDescription>
                                        </AlertDialogHeader>
                                        <AlertDialogFooter>
                                          <AlertDialogCancel>Cancel</AlertDialogCancel>
                                          <AlertDialogAction 
                                            onClick={() => handleDeleteTeamMember(team.id, member.id, member.member_name)}
                                            className="bg-destructive text-destructive-foreground hover:bg-destructive/90"
                                          >
                                            Remove Member
                                          </AlertDialogAction>
                                        </AlertDialogFooter>
                                      </AlertDialogContent>
                                    </AlertDialog>
                                  </div>
                                </div>
                              </div>
                            </Card>
                          ))}
                        </div>
                      ) : (
                        <div className="text-center py-6 mb-4">
                          <Users className="h-8 w-8 mx-auto text-muted-foreground mb-2" />
                          <p className="text-muted-foreground mb-4">No members in this team</p>
                          <Button
                            variant="outline"
                            onClick={() => openAddTeamMember(team.id)}
                          >
                            <Plus className="h-4 w-4 mr-2" />
                            Add First Member
                          </Button>
                        </div>
                      )}

                      {/* Team Action Buttons */}
                      <div className="flex gap-2 pt-4 border-t">
                        <Button
                          size="sm"
                          variant="secondary"
                          onClick={() => {
                            const teamIteration = iterations.find(it => it.team_id === team.id);
                            
                            // Use actual iteration dates if they exist, otherwise current date range
                            let startDate, endDate, weeksCount;
                            if (teamIteration) {
                              startDate = teamIteration.start_date;
                              endDate = teamIteration.end_date;
                              weeksCount = teamIteration.weeks_count;
                            } else {
                              startDate = new Date().toISOString().split('T')[0];
                              endDate = new Date(Date.now() + 14 * 24 * 60 * 60 * 1000).toISOString().split('T')[0]; // 2 weeks default
                              weeksCount = 2;
                            }
                            
                            const tempIteration = {
                              id: `temp-${team.id}`,
                              name: `${team.name} Availability`,
                              type: 'capacity_tracker' as const,
                              project_id: projectId,
                              team_id: team.id,
                              team_name: team.name,
                              start_date: startDate,
                              end_date: endDate,
                              weeks_count: weeksCount,
                              created_at: new Date().toISOString(),
                              hasRealIteration: !!teamIteration,
                              realIterationId: teamIteration?.id
                            };
                            
                            setSelectedIteration(tempIteration);
                          }}
                        >
                          <Users className="h-3 w-3 mr-1" />
                          View Availability
                        </Button>
                        {!iterations.find(it => it.team_id === team.id) && (
                          <Button
                            size="sm"
                            variant="default"
                            onClick={() => {
                              setNewlyCreatedTeamId(team.id);
                              setIterationDialogOpen(true);
                            }}
                          >
                            <Calendar className="h-3 w-3 mr-1" />
                            Create Iteration
                          </Button>
                        )}
                        <Button
                          size="sm"
                          variant="outline"
                          onClick={() => {
                            const teamIteration = iterations.find(it => it.team_id === team.id);
                            
                            // Use actual iteration dates if they exist
                            let startDate, endDate, weeksCount;
                            if (teamIteration) {
                              startDate = teamIteration.start_date;
                              endDate = teamIteration.end_date;
                              weeksCount = teamIteration.weeks_count;
                            } else {
                              startDate = new Date().toISOString().split('T')[0];
                              endDate = new Date(Date.now() + 14 * 24 * 60 * 60 * 1000).toISOString().split('T')[0]; // 2 weeks default
                              weeksCount = 2;
                            }
                            
                            const iterationData = {
                              id: `team-${team.id}`,
                              name: `${team.name} - Availability Matrix`,
                              type: 'capacity_tracker' as const,
                              project_id: projectId,
                              team_id: team.id,
                              team_name: team.name,
                              start_date: startDate,
                              end_date: endDate,
                              weeks_count: weeksCount,
                              created_at: new Date().toISOString()
                            };
                            
                            setSelectedIteration(iterationData);
                          }}
                        >
                          Edit
                        </Button>
                        <Button
                          size="sm"
                          variant="destructive"
                          onClick={() => handleDeleteTeam(team)}
                        >
                          Delete
                        </Button>
                      </div>
                    </Card>
                  ))}
                </div>
              )}
            </CardContent>
          </Card>
        </TabsContent>

        <TabsContent value="iterations" className="space-y-6">
          <Card>
            <CardHeader className="flex flex-row items-center justify-between">
              <div>
                <CardTitle className="flex items-center gap-2">
                  <Target className="h-5 w-5" />
                  Iterations
                </CardTitle>
                <p className="text-sm text-muted-foreground">
                  Manage iteration planning and capacity tracking
                </p>
              </div>
              <Button 
                onClick={() => setIterationDialogOpen(true)}
                disabled={teams.length === 0}
              >
                <Plus className="h-4 w-4 mr-2" />
                Create Iteration
              </Button>
            </CardHeader>
            <CardContent>
              {iterations.length === 0 ? (
                <div className="text-center py-8">
                  <Target className="h-12 w-12 mx-auto text-muted-foreground mb-4" />
                  <h3 className="text-lg font-semibold mb-2">No iterations yet</h3>
                  <p className="text-muted-foreground mb-4">
                    {teams.length === 0 
                      ? 'Create a team first, then start planning iterations'
                      : 'Create your first iteration to start capacity planning'
                    }
                  </p>
                  {teams.length > 0 && (
                    <Button onClick={() => setIterationDialogOpen(true)}>
                      <Plus className="h-4 w-4 mr-2" />
                      Create Iteration
                    </Button>
                  )}
                </div>
              ) : (
                         <div className="space-y-4">
                            {iterations.map((iteration) => {
                              
                              return (
                              <Card key={iteration.id} className="hover:bg-muted/50 transition-colors">
                               <CardContent className="p-4">
                                 <div className="flex items-center justify-between">
                                   <div className="flex-1">
                                     <div className="flex items-center gap-3 mb-2">
                                         <h3 className="font-semibold">
                                           {iteration.name || (iteration as any).iteration_name || 'Unnamed Iteration'}
                                         </h3>
                                         <Badge variant="outline">{iteration.weeks_count || 0} weeks</Badge>
                                      </div>
                                      <div className="text-sm text-muted-foreground space-y-1">
                                        <p>Team: {iteration.team_name || 'No team assigned'}</p>
                                        <p>Duration: {iteration.start_date ? new Date(iteration.start_date).toLocaleDateString() : 'N/A'} – {iteration.end_date ? new Date(iteration.end_date).toLocaleDateString() : 'N/A'}</p>
                                      </div>
                                    </div>
                                    <div className="flex gap-2">
                                       <Button
                                         onClick={() => {
                                           
                                           handleViewAvailability(iteration);
                                         }}
                                         variant="outline"
                                       >
                                         <Users className="h-4 w-4 mr-2" />
                                         View Availability
                                       </Button>
                                        <Button
                                           onClick={() => {
                                             
                                             setSelectedIteration(iteration);
                                           }}
                                          variant="outline"
                                        >
                                          <Users className="h-4 w-4 mr-2" />
                                          Edit Availability
                                        </Button>
                                        <Button
                                          onClick={() => {
                                            
                                            handleDeleteIteration(iteration);
                                          }}
                                          variant="destructive"
                                          size="sm"
                                        >
                                          Delete
                                        </Button>
                                     </div>
                                   </div>
                                 </CardContent>
                                </Card>
                              );
                            })}
                           </div>
              )}
            </CardContent>
          </Card>
        </TabsContent>

        <TabsContent value="analytics" className="space-y-6">
            <EnhancedTeamCapacityAnalytics 
              projectId={projectId}
              teams={teams}
              iterations={iterations}
            />
        </TabsContent>
      </Tabs>

      <TeamCreationDialog
        open={teamDialogOpen}
        onOpenChange={setTeamDialogOpen}
        projectId={projectId}
        onTeamCreated={handleTeamCreated}
      />

      <IterationCreationDialog
        open={iterationDialogOpen}
        onOpenChange={setIterationDialogOpen}
        projectId={projectId}
        teams={teams}
        preSelectedTeamId={newlyCreatedTeamId}
        onIterationCreated={handleIterationCreated}
        onClose={() => setNewlyCreatedTeamId(null)}
      />

      <TeamCapacityTrackerDialog
        open={trackerDialogOpen}
        onOpenChange={setTrackerDialogOpen}
        projectId={projectId}
        teams={teams}
        onTrackerCreated={(iteration) => {
          
          
          // Mark as real iteration so AvailabilityMatrix can save
          const realIter = {
            ...iteration,
            hasRealIteration: true,
            realIterationId: iteration.id,
          };
          
          handleIterationCreated(iteration);
          setTrackerDialogOpen(false);
          // Navigate to the availability matrix
          setSelectedIteration(realIter);
          
          
        }}
      />

      <AlertDialog open={deleteConfirmOpen} onOpenChange={setDeleteConfirmOpen}>
        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogTitle>Delete Team</AlertDialogTitle>
            <AlertDialogDescription>
              Are you sure you want to delete team "{teamToDelete?.name}"? This action cannot be undone.
            </AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel>Cancel</AlertDialogCancel>
            <AlertDialogAction onClick={confirmDeleteTeam} className="bg-destructive text-destructive-foreground">
              Delete
            </AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>

      <AlertDialog open={iterationDeleteConfirmOpen} onOpenChange={setIterationDeleteConfirmOpen}>
        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogTitle>Delete Iteration</AlertDialogTitle>
            <AlertDialogDescription>
              Are you sure you want to delete "{iterationToDelete?.name}"? This action cannot be undone and will remove all associated availability data.
            </AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel>Cancel</AlertDialogCancel>
            <AlertDialogAction onClick={confirmDeleteIteration} className="bg-destructive text-destructive-foreground hover:bg-destructive/90">
              Delete
            </AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>

      {/* Team Member Management Dialog */}
      <Dialog open={showTeamMemberDialog} onOpenChange={setShowTeamMemberDialog}>
        <DialogContent className="max-w-md">
          <DialogHeader>
            <DialogTitle>
              {editingTeamMember ? 'Edit Team Member' : 'Add Team Member'}
            </DialogTitle>
            <DialogDescription>
              {editingTeamMember 
                ? 'Update the team member details below.' 
                : 'Add a new team member with their details.'
              }
            </DialogDescription>
          </DialogHeader>
          <form onSubmit={editingTeamMember ? handleEditTeamMember : handleAddTeamMember} className="space-y-4">
            <div>
              <Label htmlFor="display_name">Name *</Label>
              <Input
                id="display_name"
                value={teamMemberForm.display_name}
                onChange={(e) => setTeamMemberForm(prev => ({ ...prev, display_name: e.target.value }))}
                placeholder="Enter member name"
                required
              />
            </div>
            <div>
              <Label htmlFor="role">Role</Label>
              <Input
                id="role"
                value={teamMemberForm.role}
                onChange={(e) => setTeamMemberForm(prev => ({ ...prev, role: e.target.value }))}
                placeholder="e.g., Developer, Designer, Manager"
              />
            </div>
            <div>
              <Label htmlFor="email">Email</Label>
              <Input
                id="email"
                type="email"
                value={teamMemberForm.email}
                onChange={(e) => setTeamMemberForm(prev => ({ ...prev, email: e.target.value }))}
                placeholder="member@company.com"
              />
            </div>
            <div>
              <Label htmlFor="work_mode">Work Mode</Label>
              <Select value={teamMemberForm.work_mode} onValueChange={(value) => setTeamMemberForm(prev => ({ ...prev, work_mode: value }))}>
                <SelectTrigger>
                  <SelectValue placeholder="Select work mode" />
                </SelectTrigger>
                <SelectContent>
                  <SelectItem value="office">Office</SelectItem>
                  <SelectItem value="wfh">Work from Home</SelectItem>
                  <SelectItem value="hybrid">Hybrid</SelectItem>
                </SelectContent>
              </Select>
            </div>
            <div className="flex justify-end gap-2">
              <Button type="button" variant="outline" onClick={() => setShowTeamMemberDialog(false)}>
                Cancel
              </Button>
              <Button type="submit">
                {editingTeamMember ? 'Update Member' : 'Add Member'}
              </Button>
            </div>
          </form>
        </DialogContent>
      </Dialog>
    </div>
  );
};