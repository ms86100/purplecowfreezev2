import React, { useState, useEffect } from 'react';
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from '@/components/ui/dialog';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { Badge } from '@/components/ui/badge';
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card';
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs';
import { Separator } from '@/components/ui/separator';
import { UserPlus, Trash2, Shield, Eye, Check, X, Info, Users, Lock } from 'lucide-react';
import { useToast } from '@/hooks/use-toast';
import { apiClient } from '@/services/api';
import { Checkbox } from '@/components/ui/checkbox';
import { RadioGroup, RadioGroupItem } from '@/components/ui/radio-group';

interface ModulePermission {
  id: string;
  user_id: string;
  module: string;
  access_level: 'read' | 'write';
  granted_by: string;
  user_email?: string;
}

interface AccessControlDialogProps {
  projectId: string;
  trigger?: React.ReactNode;
}

const MODULES = [
  { value: 'overview', label: 'Overview', description: 'Project overview and analytics dashboard' },
  { value: 'budget', label: 'Budget', description: 'Budget allocation and expense tracking' },
  { value: 'tasks_milestones', label: 'Tasks & Milestones', description: 'Task management and milestone tracking' },
  { value: 'roadmap', label: 'Roadmap', description: 'Project roadmap and timeline view' },
  { value: 'kanban', label: 'Kanban', description: 'Kanban board for task management' },
  { value: 'stakeholders', label: 'Stakeholders', description: 'Stakeholder management and communication' },
  { value: 'risk_register', label: 'Risk Register', description: 'Risk identification and mitigation' },
  { value: 'discussions', label: 'Discussions', description: 'Team discussions and communication logs' },
  { value: 'task_backlog', label: 'Task Backlog', description: 'Product backlog and user stories' },
  { value: 'team_capacity', label: 'Team Capacity', description: 'Team capacity planning and tracking' },
  { value: 'retrospectives', label: 'Retrospectives', description: 'Sprint retrospectives and action items' },
  { value: 'jira_sync', label: 'Jira Task Sync', description: 'Jira integration and task synchronization' },
  { value: 'access_control', label: 'Access Control', description: 'User permissions and access management' },
];

interface ModuleAccess {
  module: string;
  accessLevel: 'read' | 'write' | 'none';
}

export function AccessControlDialog({ projectId, trigger }: AccessControlDialogProps) {
  const [open, setOpen] = useState(false);
  const [permissions, setPermissions] = useState<ModulePermission[]>([]);
  const [userEmail, setUserEmail] = useState('');
  const [selectedModules, setSelectedModules] = useState<ModuleAccess[]>(
    MODULES.map(module => ({ module: module.value, accessLevel: 'none' as const }))
  );
  const [defaultAccessLevel, setDefaultAccessLevel] = useState<'read' | 'write'>('read');
  const [loading, setLoading] = useState(false);
  const [activeTab, setActiveTab] = useState('invite');
  const { toast } = useToast();

  useEffect(() => {
    if (open) {
      fetchPermissions();
    }
  }, [open, projectId]);

  const fetchPermissions = async () => {
    try {
      const response = await apiClient.getModulePermissions(projectId);
      
      if (!response.success) {
        toast({
          title: "Error",
          description: response.error || "Failed to fetch permissions",
          variant: "destructive",
        });
        return;
      }

      // Ensure we always set an array, even if the API returns something else
      const permissionsData = response.data;
      setPermissions(Array.isArray(permissionsData) ? permissionsData : []);
    } catch (error) {
      console.error('Error fetching permissions:', error);
      setPermissions([]); // Ensure permissions is always an array
      toast({
        title: "Error",
        description: "Failed to fetch permissions",
        variant: "destructive",
      });
    }
  };

  const handleModuleAccessChange = (moduleValue: string, accessLevel: 'read' | 'write' | 'none') => {
    setSelectedModules(prev => 
      prev.map(module => 
        module.module === moduleValue 
          ? { ...module, accessLevel } 
          : module
      )
    );
  };

  const selectAllModules = (accessLevel: 'read' | 'write') => {
    setSelectedModules(prev => 
      prev.map(module => ({ ...module, accessLevel }))
    );
  };

  const clearAllModules = () => {
    setSelectedModules(prev => 
      prev.map(module => ({ ...module, accessLevel: 'none' }))
    );
  };

  const inviteUser = async () => {
    if (!userEmail) {
      toast({
        title: "Error",
        description: "Please enter a user email",
        variant: "destructive",
      });
      return;
    }

    const modulesToGrant = selectedModules.filter(module => module.accessLevel !== 'none');
    
    if (modulesToGrant.length === 0) {
      toast({
        title: "Error",
        description: "Please select at least one module with permissions",
        variant: "destructive",
      });
      return;
    }

    setLoading(true);

    try {
      // Grant permissions for all selected modules
      const permissionPromises = modulesToGrant.map(moduleAccess => 
        apiClient.grantModulePermission({
          projectId: projectId,
          userEmail: userEmail,
          module: moduleAccess.module,
          accessLevel: moduleAccess.accessLevel as 'read' | 'write',
        })
      );

      const results = await Promise.allSettled(permissionPromises);
      
      const failedPermissions = results.filter(result => result.status === 'rejected' || !result.value.success);
      
      if (failedPermissions.length > 0) {
        toast({
          title: "Partial Success",
          description: `${modulesToGrant.length - failedPermissions.length} permissions granted, ${failedPermissions.length} failed`,
          variant: "destructive",
        });
      } else {
        toast({
          title: "Success",
          description: `Access granted to ${userEmail} for ${modulesToGrant.length} module${modulesToGrant.length > 1 ? 's' : ''}`,
        });
      }

      setUserEmail('');
      clearAllModules();
      fetchPermissions();
    } catch (error) {
      toast({
        title: "Error",
        description: "An unexpected error occurred",
        variant: "destructive",
      });
    } finally {
      setLoading(false);
    }
  };

  const removePermission = async (permissionId: string) => {
    try {
      const response = await apiClient.revokeModulePermission(permissionId);

      if (!response.success) {
        toast({
          title: "Error",
          description: response.error || "Failed to remove permission",
          variant: "destructive",
        });
        return;
      }

      toast({
        title: "Success",
        description: "Permission removed",
      });

      fetchPermissions();
    } catch (error) {
      toast({
        title: "Error",
        description: "Failed to remove permission",
        variant: "destructive",
      });
    }
  };

  const groupedPermissions = (permissions || []).reduce((acc, permission) => {
    if (!acc[permission.user_email!]) {
      acc[permission.user_email!] = [];
    }
    acc[permission.user_email!].push(permission);
    return acc;
  }, {} as Record<string, ModulePermission[]>);

  return (
    <Dialog open={open} onOpenChange={setOpen}>
      <DialogTrigger asChild>
        {trigger || (
          <Button variant="outline" size="sm">
            <Shield className="h-4 w-4 mr-2" />
            Manage Access
          </Button>
        )}
      </DialogTrigger>
      <DialogContent className="max-w-6xl max-h-[85vh] overflow-y-auto">
        <DialogHeader>
          <DialogTitle className="flex items-center gap-2">
            <Lock className="h-5 w-5" />
            Project Access Control
          </DialogTitle>
        </DialogHeader>

        <Tabs value={activeTab} onValueChange={setActiveTab} className="w-full">
          <TabsList className="grid w-full grid-cols-2">
            <TabsTrigger value="invite" className="flex items-center gap-2">
              <UserPlus className="h-4 w-4" />
              Invite Collaborator
            </TabsTrigger>
            <TabsTrigger value="manage" className="flex items-center gap-2">
              <Users className="h-4 w-4" />
              Manage Permissions
            </TabsTrigger>
          </TabsList>

          <TabsContent value="invite" className="mt-6">
            <div className="space-y-6">
              {/* User Email Input */}
              <Card>
                <CardHeader>
                  <CardTitle className="text-lg">Add New Collaborator</CardTitle>
                  <CardDescription>
                    Enter the collaborator's email and select which modules they can access
                  </CardDescription>
                </CardHeader>
                <CardContent>
                  <div className="space-y-4">
                    <div>
                      <Label htmlFor="email">Collaborator Email</Label>
                      <Input
                        id="email"
                        type="email"
                        placeholder="collaborator@example.com"
                        value={userEmail}
                        onChange={(e) => setUserEmail(e.target.value)}
                        className="max-w-md"
                      />
                    </div>
                  </div>
                </CardContent>
              </Card>

              {/* Module Selection */}
              <Card>
                <CardHeader>
                  <CardTitle className="text-lg">Module Permissions</CardTitle>
                  <CardDescription>
                    Select which modules the collaborator can access and their permission level
                  </CardDescription>
                  <div className="flex gap-2 mt-4">
                    <Button 
                      variant="outline" 
                      size="sm" 
                      onClick={() => selectAllModules('read')}
                    >
                      Select All (Read)
                    </Button>
                    <Button 
                      variant="outline" 
                      size="sm" 
                      onClick={() => selectAllModules('write')}
                    >
                      Select All (Write)
                    </Button>
                    <Button 
                      variant="outline" 
                      size="sm" 
                      onClick={clearAllModules}
                    >
                      Clear All
                    </Button>
                  </div>
                </CardHeader>
                <CardContent>
                  <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                    {MODULES.map((module) => {
                      const moduleAccess = selectedModules.find(m => m.module === module.value);
                      return (
                        <div key={module.value} className="border rounded-lg p-4 space-y-3">
                          <div>
                            <h4 className="font-medium text-sm">{module.label}</h4>
                            <p className="text-xs text-muted-foreground">{module.description}</p>
                          </div>
                          <RadioGroup
                            value={moduleAccess?.accessLevel || 'none'}
                            onValueChange={(value: 'read' | 'write' | 'none') => 
                              handleModuleAccessChange(module.value, value)
                            }
                          >
                            <div className="flex items-center space-x-2">
                              <RadioGroupItem value="none" id={`${module.value}-none`} />
                              <Label htmlFor={`${module.value}-none`} className="text-sm">
                                <span className="flex items-center gap-1">
                                  <X className="h-3 w-3 text-muted-foreground" />
                                  No Access
                                </span>
                              </Label>
                            </div>
                            <div className="flex items-center space-x-2">
                              <RadioGroupItem value="read" id={`${module.value}-read`} />
                              <Label htmlFor={`${module.value}-read`} className="text-sm">
                                <span className="flex items-center gap-1">
                                  <Eye className="h-3 w-3 text-blue-500" />
                                  Read Only
                                </span>
                              </Label>
                            </div>
                            <div className="flex items-center space-x-2">
                              <RadioGroupItem value="write" id={`${module.value}-write`} />
                              <Label htmlFor={`${module.value}-write`} className="text-sm">
                                <span className="flex items-center gap-1">
                                  <Shield className="h-3 w-3 text-green-500" />
                                  Read & Write
                                </span>
                              </Label>
                            </div>
                          </RadioGroup>
                        </div>
                      );
                    })}
                  </div>
                  
                  <Separator className="my-6" />
                  
                  <div className="flex justify-between items-center">
                    <div className="text-sm text-muted-foreground">
                      {selectedModules.filter(m => m.accessLevel !== 'none').length} modules selected
                    </div>
                    <Button 
                      onClick={inviteUser} 
                      disabled={loading || !userEmail || selectedModules.filter(m => m.accessLevel !== 'none').length === 0}
                      className="min-w-[120px]"
                    >
                      {loading ? 'Granting...' : 'Grant Access'}
                    </Button>
                  </div>
                </CardContent>
              </Card>
            </div>
          </TabsContent>

          <TabsContent value="manage" className="mt-6">
            <Card>
              <CardHeader>
                <CardTitle className="text-lg">Current Collaborators</CardTitle>
                <CardDescription>
                  View and manage existing collaborator permissions
                </CardDescription>
              </CardHeader>
              <CardContent>
                {Object.keys(groupedPermissions).length === 0 ? (
                  <div className="text-center py-8">
                    <Users className="h-12 w-12 text-muted-foreground mx-auto mb-4" />
                    <p className="text-muted-foreground">
                      No collaborators have been granted access yet.
                    </p>
                    <Button 
                      variant="outline" 
                      className="mt-4" 
                      onClick={() => setActiveTab('invite')}
                    >
                      Invite Your First Collaborator
                    </Button>
                  </div>
                ) : (
                  <div className="space-y-6">
                    {Object.entries(groupedPermissions).map(([email, userPermissions]) => (
                      <div key={email} className="border rounded-lg p-4">
                        <div className="flex items-center justify-between mb-4">
                          <div>
                            <h4 className="font-medium">{email}</h4>
                            <p className="text-sm text-muted-foreground">
                              {userPermissions.length} module{userPermissions.length !== 1 ? 's' : ''} • {
                                userPermissions.filter(p => p.access_level === 'write').length
                              } with write access
                            </p>
                          </div>
                          <Badge variant="secondary">
                            Active Collaborator
                          </Badge>
                        </div>
                        
                        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-3">
                          {userPermissions.map(permission => (
                            <div key={permission.id} className="flex items-center justify-between bg-muted/50 rounded-lg p-3">
                              <div className="flex items-center gap-2">
                                {permission.access_level === 'write' ? (
                                  <Shield className="h-4 w-4 text-green-500" />
                                ) : (
                                  <Eye className="h-4 w-4 text-blue-500" />
                                )}
                                <div>
                                  <span className="text-sm font-medium">
                                    {MODULES.find(m => m.value === permission.module)?.label || permission.module}
                                  </span>
                                  <div className="flex items-center gap-1">
                                    <Badge 
                                      variant={permission.access_level === 'write' ? 'default' : 'secondary'} 
                                      className="text-xs h-5"
                                    >
                                      {permission.access_level === 'write' ? 'Read & Write' : 'Read Only'}
                                    </Badge>
                                  </div>
                                </div>
                              </div>
                              <Button
                                variant="ghost"
                                size="sm"
                                onClick={() => removePermission(permission.id)}
                                className="h-8 w-8 p-0 hover:bg-destructive hover:text-destructive-foreground"
                              >
                                <Trash2 className="h-3 w-3" />
                              </Button>
                            </div>
                          ))}
                        </div>
                      </div>
                    ))}
                  </div>
                )}
              </CardContent>
            </Card>
          </TabsContent>
        </Tabs>
      </DialogContent>
    </Dialog>
  );
}