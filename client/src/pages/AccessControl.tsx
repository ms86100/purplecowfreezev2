import React, { useState, useEffect } from 'react';
import { useLocation } from 'wouter';
import { useApiAuth } from '@/hooks/useApiAuth';
import { apiClient } from '@/services/api';
import { useToast } from '@/hooks/use-toast';
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '@/components/ui/select';
import { Badge } from '@/components/ui/badge';
import { Checkbox } from '@/components/ui/checkbox';
import { Label } from '@/components/ui/label';
import { Trash2, Plus, Shield, Search, Users, Eye, Filter, UserCheck, Settings, User, LogOut } from 'lucide-react';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs';
import { Separator } from '@/components/ui/separator';
import { SidebarProvider, SidebarTrigger } from '@/components/ui/sidebar';
import { ProjectSidebar } from '@/components/ProjectSidebar';
import { ProjectBadge } from '@/components/ProjectBadge';
import { Avatar, AvatarFallback } from '@/components/ui/avatar';
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuSeparator, DropdownMenuTrigger } from '@/components/ui/dropdown-menu';

interface Project {
  id: string;
  name: string;
}

interface ModulePermission {
  id: string;
  project_id: string;
  project_name: string;
  user_id: string;
  user_email: string;
  module: string;
  access_level: 'read' | 'write';
  granted_by: string;
  created_at: string;
}

const MODULES = [
  { name: 'overview', label: 'Overview', description: 'Project overview and analytics dashboard' },
  { name: 'budget', label: 'Budget', description: 'Budget allocation and expense tracking' },
  { name: 'tasks_milestones', label: 'Tasks & Milestones', description: 'Task management and milestone tracking' },
  { name: 'roadmap', label: 'Roadmap', description: 'Project roadmap and timeline view' },
  { name: 'kanban', label: 'Kanban', description: 'Kanban board for task management' },
  { name: 'stakeholders', label: 'Stakeholders', description: 'Stakeholder management and communication' },
  { name: 'risk_register', label: 'Risk Register', description: 'Risk identification and mitigation' },
  { name: 'discussions', label: 'Discussions', description: 'Team discussions and communication logs' },
  { name: 'task_backlog', label: 'Task Backlog', description: 'Product backlog and user stories' },
  { name: 'team_capacity', label: 'Team Capacity', description: 'Team capacity planning and tracking' },
  { name: 'retrospectives', label: 'Retrospectives', description: 'Sprint retrospectives and action items' },
];

export default function AccessControl() {
  const { user } = useApiAuth();
  const [, setLocation] = useLocation();
  const [userRole, setUserRole] = useState<string | null>(null);
  const { toast } = useToast();
  const [projects, setProjects] = useState<Project[]>([]);
  const [permissions, setPermissions] = useState<ModulePermission[]>([]);
  const [loading, setLoading] = useState(false);
  const [userEmail, setUserEmail] = useState('');
  const [selectedProject, setSelectedProject] = useState('');
  const [selectedModules, setSelectedModules] = useState<string[]>([]);
  const [selectedAccess, setSelectedAccess] = useState<'read' | 'write'>('read');
  const [searchTerm, setSearchTerm] = useState('');
  const [filterProject, setFilterProject] = useState('all');
  const [filterAccess, setFilterAccess] = useState('all');
  const [activeTab, setActiveTab] = useState('overview');

  useEffect(() => {
    if (user) {
      fetchUserRole();
      fetchProjects();
      fetchPermissions();
    }
  }, [user]);

  const fetchUserRole = async () => {
    if (!user) return;
    
    try {
      // Get user role from profiles/user_roles via API if needed
      // For now, assume regular user unless admin
      setUserRole('project_coordinator');
    } catch (error) {
      console.error('Error fetching user role:', error);
    }
  };

  const fetchProjects = async () => {
    try {
      const response = await apiClient.getProjects();
      if (!response.success) {
        throw new Error(response.error || 'Failed to fetch projects');
      }
      setProjects(response.data || []);
    } catch (error) {
      console.error('Error fetching projects:', error);
      toast({
        title: "Error",
        description: "Failed to fetch projects",
        variant: "destructive",
      });
    }
  };

  const fetchPermissions = async () => {
    try {
      const response = await apiClient.getAllPermissions();
      if (!response.success) {
        throw new Error(response.error || 'Failed to fetch permissions');
      }
      
      setPermissions(response.data.permissions || []);
    } catch (error) {
      console.error('Error fetching permissions:', error);
      toast({
        title: "Error",
        description: "Failed to fetch permissions",
        variant: "destructive",
      });
    }
  };

  const grantAccess = async () => {
    if (!userEmail || !selectedProject || selectedModules.length === 0) {
      toast({
        title: "Error",
        description: "Please fill in all fields and select at least one module",
        variant: "destructive",
      });
      return;
    }

    setLoading(true);

    try {
      // Grant access for each selected module using the API
      const permissionPromises = selectedModules.map(module => 
        apiClient.grantModulePermission({
          projectId: selectedProject,
          userEmail: userEmail,
          module,
          accessLevel: selectedAccess,
        })
      );

      const results = await Promise.all(permissionPromises);
      const errors = results.filter(result => !result.success);
      
      if (errors.length > 0) {
        throw new Error(`Failed to grant access to ${errors.length} modules`);
      }

      toast({
        title: "Success",
        description: "Access granted successfully",
      });

      // Reset form
      setUserEmail('');
      setSelectedProject('');
      setSelectedModules([]);
      setSelectedAccess('read');

      // Refresh permissions
      fetchPermissions();
    } catch (error) {
      console.error('Error granting access:', error);
      toast({
        title: "Error",
        description: "Failed to grant access",
        variant: "destructive",
      });
    } finally {
      setLoading(false);
    }
  };

  const removePermission = async (permissionId: string) => {
    try {
      // Find the permission to get project and user info for revocation
      const permission = permissions.find(p => p.id === permissionId);
      if (!permission) {
        throw new Error('Permission not found');
      }

      const response = await apiClient.revokeModulePermission(permissionId);

      if (!response.success) {
        throw new Error(response.error || 'Failed to remove permission');
      }

      toast({
        title: "Success",
        description: "Permission removed successfully",
      });

      fetchPermissions();
    } catch (error) {
      console.error('Error removing permission:', error);
      toast({
        title: "Error",
        description: "Failed to remove permission",
        variant: "destructive",
      });
    }
  };

  // Filter permissions based on search and filter criteria
  const filteredPermissions = permissions.filter(permission => {
    const matchesSearch = 
      permission.user_email.toLowerCase().includes(searchTerm.toLowerCase()) ||
      permission.project_name.toLowerCase().includes(searchTerm.toLowerCase()) ||
      MODULES.find(m => m.name === permission.module)?.label.toLowerCase().includes(searchTerm.toLowerCase());
    
    const matchesProject = filterProject === 'all' || permission.project_id === filterProject;
    const matchesAccess = filterAccess === 'all' || permission.access_level === filterAccess;
    
    return matchesSearch && matchesProject && matchesAccess;
  });

  // Group permissions by user for better visualization
  const groupedPermissions = filteredPermissions.reduce((acc, permission) => {
    if (!acc[permission.user_email]) {
      acc[permission.user_email] = [];
    }
    acc[permission.user_email].push(permission);
    return acc;
  }, {} as Record<string, ModulePermission[]>);

  // Get statistics
  const stats = {
    totalUsers: Object.keys(groupedPermissions).length,
    totalPermissions: permissions.length,
    readPermissions: permissions.filter(p => p.access_level === 'read').length,
    writePermissions: permissions.filter(p => p.access_level === 'write').length,
  };

  // Use the first available project for sidebar context, or fallback
  const sidebarProjectId = projects.length > 0 ? projects[0].id : '';

  if (userRole !== 'admin' && projects.length === 0) {
    return (
      <SidebarProvider>
        <div className="min-h-screen flex w-full flex-col">
          {/* Header */}
          <header className="h-16 border-b bg-card/95 backdrop-blur supports-[backdrop-filter]:bg-card/60 sticky top-0 z-50">
            <div className="flex h-16 items-center justify-between px-6">
              <div className="flex items-center gap-4">
                <div className="flex items-center gap-3">
                  <div className="w-8 h-8 bg-primary rounded-lg flex items-center justify-center">
                    <div className="w-4 h-4 bg-primary-foreground rounded-sm"></div>
                  </div>
                  <div>
                    <h1 className="text-lg font-semibold text-airbus-primary">Airbus Project Hub</h1>
                    <p className="text-xs text-muted-foreground">Enterprise Platform</p>
                  </div>
                </div>
                <div className="ml-8 flex items-center gap-4">
                  <h2 className="text-base font-medium text-foreground">Access Control</h2>
                </div>
              </div>
              
              <div className="flex items-center gap-3">
                <DropdownMenu>
                  <DropdownMenuTrigger asChild>
                    <Button variant="ghost" className="relative h-8 w-8 rounded-full">
                      <Avatar className="h-8 w-8">
                        <AvatarFallback className="bg-muted text-muted-foreground text-sm">
                          {user?.email?.charAt(0).toUpperCase() || 'U'}
                        </AvatarFallback>
                      </Avatar>
                    </Button>
                  </DropdownMenuTrigger>
                  <DropdownMenuContent className="w-56" align="end" forceMount>
                    <div className="flex items-center justify-start gap-2 p-2">
                      <div className="flex flex-col space-y-1 leading-none">
                        <p className="font-medium">{user?.email}</p>
                      </div>
                    </div>
                    <DropdownMenuSeparator />
                    <DropdownMenuItem onClick={() => setLocation('/')}>
                      <User className="mr-2 h-4 w-4" />
                      Dashboard
                    </DropdownMenuItem>
                    <DropdownMenuItem>
                      <Settings className="mr-2 h-4 w-4" />
                      Settings
                    </DropdownMenuItem>
                    <DropdownMenuSeparator />
                    <DropdownMenuItem onClick={() => setLocation('/auth')}>
                      <LogOut className="mr-2 h-4 w-4" />
                      Sign out
                    </DropdownMenuItem>
                  </DropdownMenuContent>
                </DropdownMenu>
              </div>
            </div>
          </header>

          <div className="flex flex-1">
            <main className="flex-1 overflow-auto">
              <div className="container mx-auto py-8">
                <div className="flex items-center gap-2 mb-6">
                  <Shield className="h-6 w-6 text-brand-primary" />
                  <h1 className="text-3xl font-bold text-text-primary">Access Control</h1>
                </div>
                <Card>
                  <CardHeader>
                    <CardTitle>No Projects Found</CardTitle>
                    <CardDescription>
                      You must be a project owner or administrator to manage access control.
                    </CardDescription>
                  </CardHeader>
                </Card>
              </div>
            </main>
          </div>
        </div>
      </SidebarProvider>
    );
  }

  return (
    <SidebarProvider>
      <div className="min-h-screen flex w-full flex-col">
        {/* Header */}
        <header className="h-16 border-b bg-card/95 backdrop-blur supports-[backdrop-filter]:bg-card/60 sticky top-0 z-50">
          <div className="flex h-16 items-center justify-between px-6">
            <div className="flex items-center gap-4">
              <SidebarTrigger className="h-6 w-6" />
              <div className="flex items-center gap-3">
                <div className="w-8 h-8 bg-primary rounded-lg flex items-center justify-center">
                  <div className="w-4 h-4 bg-primary-foreground rounded-sm"></div>
                </div>
                <div>
                  <h1 className="text-lg font-semibold text-airbus-primary">Airbus Project Hub</h1>
                  <p className="text-xs text-muted-foreground">Enterprise Platform</p>
                </div>
              </div>
              <div className="ml-8 flex items-center gap-4">
                <h2 className="text-base font-medium text-foreground">Access Control</h2>
                {sidebarProjectId && (
                  <div className="border-l border-border pl-4">
                    <ProjectBadge projectId={sidebarProjectId} size="md" />
                  </div>
                )}
              </div>
            </div>
            
            <div className="flex items-center gap-3">
              <DropdownMenu>
                <DropdownMenuTrigger asChild>
                  <Button variant="ghost" className="relative h-8 w-8 rounded-full">
                    <Avatar className="h-8 w-8">
                      <AvatarFallback className="bg-muted text-muted-foreground text-sm">
                        {user?.email?.charAt(0).toUpperCase() || 'U'}
                      </AvatarFallback>
                    </Avatar>
                  </Button>
                </DropdownMenuTrigger>
                <DropdownMenuContent className="w-56" align="end" forceMount>
                  <div className="flex items-center justify-start gap-2 p-2">
                    <div className="flex flex-col space-y-1 leading-none">
                      <p className="font-medium">{user?.email}</p>
                    </div>
                  </div>
                  <DropdownMenuSeparator />
                  <DropdownMenuItem onClick={() => setLocation('/')}>
                    <User className="mr-2 h-4 w-4" />
                    Dashboard
                  </DropdownMenuItem>
                  <DropdownMenuItem>
                    <Settings className="mr-2 h-4 w-4" />
                    Settings
                  </DropdownMenuItem>
                  <DropdownMenuSeparator />
                  <DropdownMenuItem onClick={() => setLocation('/auth')}>
                    <LogOut className="mr-2 h-4 w-4" />
                    Sign out
                  </DropdownMenuItem>
                </DropdownMenuContent>
              </DropdownMenu>
            </div>
          </div>
        </header>

        <div className="flex flex-1">
          {sidebarProjectId && <ProjectSidebar projectId={sidebarProjectId} />}
          <main className="flex-1 overflow-auto">
            <div className="container mx-auto py-8 space-y-6">
      <div className="flex items-center justify-between mb-6">
        <div className="flex items-center gap-3">
          <Shield className="h-8 w-8 text-brand-primary" />
          <div>
            <h1 className="text-3xl font-bold text-text-primary">Access Control</h1>
            <p className="text-text-muted">Manage team access and permissions across all projects</p>
          </div>
        </div>
        
        {/* Quick Stats */}
        <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
          <Card className="p-3">
            <div className="text-center">
              <div className="text-2xl font-bold text-brand-primary">{stats.totalUsers}</div>
              <div className="text-xs text-text-muted">Users</div>
            </div>
          </Card>
          <Card className="p-3">
            <div className="text-center">
              <div className="text-2xl font-bold text-green-600">{stats.writePermissions}</div>
              <div className="text-xs text-text-muted">Write Access</div>
            </div>
          </Card>
          <Card className="p-3">
            <div className="text-center">
              <div className="text-2xl font-bold text-blue-600">{stats.readPermissions}</div>
              <div className="text-xs text-text-muted">Read Access</div>
            </div>
          </Card>
          <Card className="p-3">
            <div className="text-center">
              <div className="text-2xl font-bold text-text-primary">{projects.length}</div>
              <div className="text-xs text-text-muted">Projects</div>
            </div>
          </Card>
        </div>
      </div>

      <Tabs value={activeTab} onValueChange={setActiveTab} className="w-full">
        <TabsList className="grid w-full grid-cols-3">
          <TabsTrigger value="overview" className="flex items-center gap-2">
            <Eye className="h-4 w-4" />
            Overview
          </TabsTrigger>
          <TabsTrigger value="grant" className="flex items-center gap-2">
            <UserCheck className="h-4 w-4" />
            Grant Access
          </TabsTrigger>
          <TabsTrigger value="manage" className="flex items-center gap-2">
            <Settings className="h-4 w-4" />
            Manage Permissions
          </TabsTrigger>
        </TabsList>

        <TabsContent value="overview" className="mt-6">
          <div className="space-y-6">
            {/* Search and Filters */}
            <Card>
              <CardHeader>
                <CardTitle className="flex items-center gap-2">
                  <Users className="h-5 w-5" />
                  Team Access Overview
                </CardTitle>
                <CardDescription>
                  See who has access to what across all your projects
                </CardDescription>
              </CardHeader>
              <CardContent>
                <div className="flex flex-col md:flex-row gap-4 mb-6">
                  <div className="flex-1">
                    <div className="relative">
                      <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 text-gray-400 h-4 w-4" />
                      <Input
                        placeholder="Search users, projects, or modules..."
                        value={searchTerm}
                        onChange={(e) => setSearchTerm(e.target.value)}
                        className="pl-10"
                      />
                    </div>
                  </div>
                  <Select value={filterProject} onValueChange={setFilterProject}>
                    <SelectTrigger className="w-48">
                      <SelectValue placeholder="Filter by project" />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="all">All Projects</SelectItem>
                      {projects.map((project) => (
                        <SelectItem key={project.id} value={project.id}>
                          {project.name}
                        </SelectItem>
                      ))}
                    </SelectContent>
                  </Select>
                  <Select value={filterAccess} onValueChange={setFilterAccess}>
                    <SelectTrigger className="w-32">
                      <SelectValue placeholder="Access level" />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="all">All Access</SelectItem>
                      <SelectItem value="read">Read Only</SelectItem>
                      <SelectItem value="write">Write Access</SelectItem>
                    </SelectContent>
                  </Select>
                </div>

                {/* User Groups */}
                {Object.keys(groupedPermissions).length === 0 ? (
                  <div className="text-center py-12">
                    <Users className="h-16 w-16 text-gray-300 mx-auto mb-4" />
                    <h3 className="text-lg font-medium text-gray-900 mb-2">No permissions found</h3>
                    <p className="text-gray-500 mb-4">
                      {searchTerm || filterProject !== 'all' || filterAccess !== 'all' 
                        ? 'Try adjusting your search or filters'
                        : 'No team members have been granted access yet'
                      }
                    </p>
                    <Button 
                      variant="outline" 
                      onClick={() => setActiveTab('grant')}
                    >
                      Grant First Access
                    </Button>
                  </div>
                ) : (
                  <div className="space-y-4">
                    {Object.entries(groupedPermissions).map(([email, userPermissions]) => (
                      <Card key={email} className="p-4">
                        <div className="flex items-center justify-between mb-4">
                          <div className="flex items-center gap-3">
                            <div className="w-10 h-10 bg-brand-primary rounded-full flex items-center justify-center text-white font-medium">
                              {email.charAt(0).toUpperCase()}
                            </div>
                            <div>
                              <h4 className="font-medium">{email}</h4>
                              <p className="text-sm text-text-muted">
                                {userPermissions.length} permission{userPermissions.length !== 1 ? 's' : ''} • {
                                  userPermissions.filter(p => p.access_level === 'write').length
                                } with write access
                              </p>
                            </div>
                          </div>
                          <Badge variant="secondary">
                            Active Member
                          </Badge>
                        </div>
                        
                        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-3">
                          {userPermissions.map(permission => (
                            <div key={permission.id} className="flex items-center justify-between bg-gray-50 rounded-lg p-3">
                              <div className="flex items-center gap-2">
                                {permission.access_level === 'write' ? (
                                  <Shield className="h-4 w-4 text-green-500" />
                                ) : (
                                  <Eye className="h-4 w-4 text-blue-500" />
                                )}
                                <div>
                                  <div className="text-sm font-medium">
                                    {MODULES.find(m => m.name === permission.module)?.label || permission.module}
                                  </div>
                                  <div className="text-xs text-text-muted">{permission.project_name}</div>
                                  <Badge 
                                    variant={permission.access_level === 'write' ? 'default' : 'secondary'} 
                                    className="text-xs h-5 mt-1"
                                  >
                                    {permission.access_level === 'write' ? 'Write' : 'Read'}
                                  </Badge>
                                </div>
                              </div>
                              <Button
                                variant="ghost"
                                size="sm"
                                onClick={() => removePermission(permission.id)}
                                className="h-8 w-8 p-0 hover:bg-red-100 hover:text-red-600"
                              >
                                <Trash2 className="h-3 w-3" />
                              </Button>
                            </div>
                          ))}
                        </div>
                      </Card>
                    ))}
                  </div>
                )}
              </CardContent>
            </Card>
          </div>
        </TabsContent>

        <TabsContent value="grant" className="mt-6">
          <Card>
            <CardHeader>
              <CardTitle>Grant Module Access</CardTitle>
              <CardDescription>
                Invite collaborators and assign specific module permissions
              </CardDescription>
            </CardHeader>
            <CardContent className="space-y-6">
              <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
                <Input
                  placeholder="User email"
                  value={userEmail}
                  onChange={(e) => setUserEmail(e.target.value)}
                />
                <Select value={selectedProject} onValueChange={setSelectedProject}>
                  <SelectTrigger>
                    <SelectValue placeholder="Select project" />
                  </SelectTrigger>
                  <SelectContent>
                    {projects.map((project) => (
                      <SelectItem key={project.id} value={project.id}>
                        {project.name}
                      </SelectItem>
                    ))}
                  </SelectContent>
                </Select>
                <Select value={selectedAccess} onValueChange={(value: 'read' | 'write') => setSelectedAccess(value)}>
                  <SelectTrigger>
                    <SelectValue />
                  </SelectTrigger>
                  <SelectContent>
                    <SelectItem value="read">Read Only</SelectItem>
                    <SelectItem value="write">Read & Write</SelectItem>
                  </SelectContent>
                </Select>
              </div>
              
              <Separator />
              
              <div className="space-y-4">
                <div className="flex items-center justify-between">
                  <Label className="text-base font-medium">Select Modules</Label>
                  <div className="flex gap-2">
                    <Button 
                      variant="outline" 
                      size="sm" 
                      onClick={() => setSelectedModules(MODULES.map(m => m.name))}
                    >
                      Select All
                    </Button>
                    <Button 
                      variant="outline" 
                      size="sm" 
                      onClick={() => setSelectedModules([])}
                    >
                      Clear All
                    </Button>
                  </div>
                </div>
                
                <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                  {MODULES.map((module) => (
                    <div key={module.name} className="border rounded-lg p-4 space-y-2">
                      <div className="flex items-center space-x-2">
                        <Checkbox
                          id={module.name}
                          checked={selectedModules.includes(module.name)}
                          onCheckedChange={(checked) => {
                            if (checked) {
                              setSelectedModules([...selectedModules, module.name]);
                            } else {
                              setSelectedModules(selectedModules.filter(m => m !== module.name));
                            }
                          }}
                        />
                        <Label 
                          htmlFor={module.name}
                          className="font-medium cursor-pointer"
                        >
                          {module.label}
                        </Label>
                      </div>
                      <p className="text-sm text-text-muted">{module.description}</p>
                    </div>
                  ))}
                </div>
                
                {selectedModules.length > 0 && (
                  <div className="bg-gray-50 rounded-lg p-4">
                    <h4 className="font-medium mb-2">Selected Modules ({selectedModules.length})</h4>
                    <div className="flex flex-wrap gap-2">
                      {selectedModules.map(module => (
                        <Badge key={module} variant="secondary" className="flex items-center gap-1">
                          {MODULES.find(m => m.name === module)?.label}
                          <button
                            onClick={() => setSelectedModules(selectedModules.filter(m => m !== module))}
                            className="ml-1 hover:text-red-600"
                          >
                            ×
                          </button>
                        </Badge>
                      ))}
                    </div>
                  </div>
                )}

                <Button onClick={grantAccess} disabled={loading} className="w-full" size="lg">
                  <Plus className="h-4 w-4 mr-2" />
                  Grant {selectedAccess === 'write' ? 'Write' : 'Read'} Access to {selectedModules.length} Module{selectedModules.length !== 1 ? 's' : ''}
                </Button>
              </div>
            </CardContent>
          </Card>
        </TabsContent>

        <TabsContent value="manage" className="mt-6">
          <Card>
            <CardHeader>
              <CardTitle>All Permissions</CardTitle>
              <CardDescription>
                Detailed view of all permissions across projects
              </CardDescription>
            </CardHeader>
            <CardContent>
              <Table>
                <TableHeader>
                  <TableRow>
                    <TableHead>User</TableHead>
                    <TableHead>Project</TableHead>
                    <TableHead>Module</TableHead>
                    <TableHead>Access Level</TableHead>
                    <TableHead>Granted Date</TableHead>
                    <TableHead>Actions</TableHead>
                  </TableRow>
                </TableHeader>
                <TableBody>
                  {filteredPermissions.map((permission) => (
                    <TableRow key={permission.id}>
                      <TableCell className="font-medium">{permission.user_email}</TableCell>
                      <TableCell>{permission.project_name}</TableCell>
                      <TableCell>
                        {MODULES.find(m => m.name === permission.module)?.label || permission.module}
                      </TableCell>
                      <TableCell>
                        <Badge variant={permission.access_level === 'write' ? 'default' : 'secondary'}>
                          {permission.access_level === 'write' ? 'Write' : 'Read'}
                        </Badge>
                      </TableCell>
                      <TableCell>
                        {new Date(permission.created_at).toLocaleDateString()}
                      </TableCell>
                      <TableCell>
                        <Button
                          variant="outline"
                          size="sm"
                          onClick={() => removePermission(permission.id)}
                        >
                          <Trash2 className="h-4 w-4" />
                        </Button>
                      </TableCell>
                    </TableRow>
                  ))}
                  {filteredPermissions.length === 0 && (
                    <TableRow>
                      <TableCell colSpan={6} className="text-center text-text-muted">
                        No permissions found
                      </TableCell>
                    </TableRow>
                  )}
                </TableBody>
              </Table>
            </CardContent>
          </Card>
        </TabsContent>
      </Tabs>
            </div>
          </main>
        </div>
      </div>
    </SidebarProvider>
  );
}