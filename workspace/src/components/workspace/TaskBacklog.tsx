import React, { useState, useEffect } from 'react';
import { Plus, Edit2, Trash2, ArrowRight, Calendar, User, Download, Upload, CheckSquare, Square, Settings, ExternalLink, CheckCircle, XCircle, Clock, AlertTriangle, RefreshCw, Link, History } from 'lucide-react';
import { Button } from '@/components/ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Badge } from '@/components/ui/badge';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { Textarea } from '@/components/ui/textarea';
import { Dialog, DialogContent, DialogDescription, DialogHeader, DialogTitle, DialogTrigger } from '@/components/ui/dialog';
import { AlertDialog, AlertDialogAction, AlertDialogCancel, AlertDialogContent, AlertDialogDescription, AlertDialogFooter, AlertDialogHeader, AlertDialogTitle, AlertDialogTrigger } from '@/components/ui/alert-dialog';
import { SimpleSelect, SimpleSelectItem } from '@/components/ui/simple-select';
import { Alert, AlertDescription } from '@/components/ui/alert';
import { Switch } from '@/components/ui/switch';
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs';
import { Separator } from '@/components/ui/separator';
import { apiClient } from '@/services/api';
import { useApiAuth } from '@/hooks/useApiAuth';
import { useToast } from '@/hooks/use-toast';

interface TaskBacklogProps {
  projectId: string;
}

interface BacklogItem {
  id: string;
  title: string;
  description: string;
  priority: string;
  status: string;
  owner_id: string;
  target_date: string;
  source_type: string;
  source_id: string;
  created_at: string;
  updated_at: string;
  jira_synced?: boolean;
  jira_issue_key?: string;
  jira_issue_id?: string;
  jira_sync_enabled?: boolean;
  jira_last_sync?: string;
}

interface Stakeholder {
  id: string;
  name: string;
  email?: string;
  department?: string;
}

interface Milestone {
  id: string;
  name: string;
  status: string;
}

interface JiraIntegration {
  id: string;
  project_id: string;
  jira_base_url: string;
  jira_email: string;
  jira_project_key: string;
  enabled: boolean;
  sync_enabled: boolean;
  auto_sync: boolean;
  last_sync: string | null;
  created_at: string;
}

interface JiraSyncHistory {
  id: string;
  jira_issue_key: string | null;
  sync_direction: string;
  operation: string;
  status: string;
  error_message: string | null;
  created_at: string;
}

const priorityOptions = [
  { value: 'low', label: 'Low' },
  { value: 'medium', label: 'Medium' },
  { value: 'high', label: 'High' },
  { value: 'critical', label: 'Critical' }
];

export function TaskBacklog({ projectId }: TaskBacklogProps) {
  const { user } = useApiAuth();
  const { toast } = useToast();
  const [backlogItems, setBacklogItems] = useState<BacklogItem[]>([]);
  const [stakeholders, setStakeholders] = useState<Stakeholder[]>([]);
  const [milestones, setMilestones] = useState<Milestone[]>([]);
  const [searchTerm, setSearchTerm] = useState('');
  const [showAddDialog, setShowAddDialog] = useState(false);
  const [showEditDialog, setShowEditDialog] = useState(false);
  const [showMoveDialog, setShowMoveDialog] = useState(false);
  const [editingItem, setEditingItem] = useState<BacklogItem | null>(null);
  const [movingItem, setMovingItem] = useState<BacklogItem | null>(null);
  const [selectedItems, setSelectedItems] = useState<Set<string>>(new Set());
  
  // Jira Integration State
  const [integration, setIntegration] = useState<JiraIntegration | null>(null);
  const [syncHistory, setSyncHistory] = useState<JiraSyncHistory[]>([]);
  const [isConfigOpen, setIsConfigOpen] = useState(false);
  const [isTestingConnection, setIsTestingConnection] = useState(false);
  const [connectionStatus, setConnectionStatus] = useState<'success' | 'error' | null>(null);
  const [isSyncing, setIsSyncing] = useState(false);
  const [jiraConfig, setJiraConfig] = useState({
    jira_base_url: '',
    jira_email: '',
    jira_api_token: '',
    jira_project_key: ''
  });
  
  const [formData, setFormData] = useState({
    title: '',
    description: '',
    priority: 'medium',
    owner_id: '',
    target_date: ''
  });

  const [selectedMilestone, setSelectedMilestone] = useState('');

  useEffect(() => {
    fetchBacklogItems();
    fetchStakeholders();
    fetchMilestones();
    fetchIntegration();
    fetchSyncHistory();
  }, [projectId]);

  const fetchBacklogItems = async () => {
    try {
      const response = await apiClient.getBacklog(projectId);
      if (!response.success) {
        throw new Error(response.error || 'Failed to fetch backlog items');
      }
      setBacklogItems(response.data.items || []);
    } catch (error) {
      console.error('Error fetching backlog items:', error);
    }
  };

  const fetchStakeholders = async () => {
    try {
      const response = await apiClient.getStakeholders(projectId);
      if (!response.success) {
        throw new Error(response.error || 'Failed to fetch stakeholders');
      }
      setStakeholders(response.data.stakeholders || []);
    } catch (error) {
      console.error('Error fetching stakeholders:', error);
    }
  };

  const fetchMilestones = async () => {
    try {
      const response = await apiClient.getRoadmap(projectId);
      if (!response.success) {
        throw new Error(response.error || 'Failed to fetch milestones');
      }
      // Extract milestones from roadmap response
      setMilestones(response.data.milestones || []);
    } catch (error) {
      console.error('Error fetching milestones:', error);
    }
  };

  // Helper to get auth token from localStorage
  const getAuthToken = (): string | null => {
    try {
      const storedAuth = localStorage.getItem('auth_session') || localStorage.getItem('app_session');
      if (storedAuth) {
        const session = JSON.parse(storedAuth);
        return session?.access_token || session?.token || session?.accessToken || null;
      }
      return null;
    } catch {
      return null;
    }
  };

  const fetchIntegration = async () => {
    try {
      const token = getAuthToken();
      if (!token) {
        return;
      }
      
      const response = await fetch(`/api/jira-service/projects/${projectId}/integration`, {
        headers: {
          'Authorization': `Bearer ${token}`
        }
      });
      const result = await response.json();
      
      if (result.success) {
        setIntegration(result.data);
        if (result.data) {
          setJiraConfig({
            jira_base_url: result.data.jira_base_url || '',
            jira_email: result.data.jira_email || '',
            jira_api_token: '', // Never populate API token for security
            jira_project_key: result.data.jira_project_key || ''
          });
        }
      } else {
        // Set integration to null if no integration exists (normal case)
        setIntegration(null);
      }
    } catch (error) {
      console.error('Error fetching Jira integration:', error);
      setIntegration(null);
    }
  };

  const fetchSyncHistory = async () => {
    try {
      const token = getAuthToken();
      if (!token) return;
      
      const response = await fetch(`/api/jira-service/projects/${projectId}/sync-history`, {
        headers: {
          'Authorization': `Bearer ${token}`
        }
      });
      const result = await response.json();
      
      if (result.success) {
        setSyncHistory(result.data || []);
      }
    } catch (error) {
      console.error('Error fetching sync history:', error);
    }
  };

  const testConnection = async () => {
    if (!integration) {
      toast({
        title: "Configuration Required",
        description: "Please configure Jira integration first",
        variant: "destructive"
      });
      return;
    }

    setIsTestingConnection(true);
    setConnectionStatus(null);

    try {
      const token = getAuthToken();
      if (!token) {
        toast({
          title: "Authentication Required",
          description: "Please log in to test the connection",
          variant: "destructive"
        });
        return;
      }
      
      const response = await fetch(`/api/jira-service/projects/${projectId}/test-connection`, {
        method: 'POST',
        headers: {
          'Authorization': `Bearer ${token}`
        }
      });
      const result = await response.json();
      
      if (result.success) {
        setConnectionStatus('success');
        toast({
          title: "Connection Successful",
          description: "Jira connection is working properly"
        });
      } else {
        setConnectionStatus('error');
        toast({
          title: "Connection Failed", 
          description: result.error || "Unable to connect to Jira",
          variant: "destructive"
        });
      }
    } catch (error) {
      setConnectionStatus('error');
      toast({
        title: "Connection Error",
        description: "Failed to test Jira connection",
        variant: "destructive"
      });
    } finally {
      setIsTestingConnection(false);
    }
  };

  const saveConfiguration = async () => {
    if (!jiraConfig.jira_base_url || !jiraConfig.jira_email || !jiraConfig.jira_api_token || !jiraConfig.jira_project_key) {
      toast({
        title: "Missing Fields",
        description: "Please fill in all required fields",
        variant: "destructive"
      });
      return;
    }

    try {
      const token = getAuthToken();
      if (!token) {
        toast({
          title: "Authentication Required",
          description: "Please log in to save configuration",
          variant: "destructive"
        });
        return;
      }
      
      const response = await fetch(`/api/jira-service/projects/${projectId}/integration`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${token}`
        },
        body: JSON.stringify(jiraConfig)
      });
      const result = await response.json();
      
      if (result.success) {
        toast({
          title: "Configuration Saved",
          description: "Jira integration has been configured successfully"
        });
        setIsConfigOpen(false);
        fetchIntegration();
      } else {
        toast({
          title: "Configuration Failed",
          description: result.error || "Failed to save configuration",
          variant: "destructive"
        });
      }
    } catch (error) {
      toast({
        title: "Error",
        description: "Failed to save Jira configuration",
        variant: "destructive"
      });
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user || !formData.title.trim()) return;

    try {
      const response = await apiClient.createBacklogItem(projectId, {
        title: formData.title,
        description: formData.description || undefined,
        priority: formData.priority,
        ownerId: formData.owner_id || undefined,
        targetDate: formData.target_date || undefined,
        sourceType: 'manual'
      });

      if (!response.success) {
        throw new Error(response.error || 'Failed to create backlog item');
      }
      
      toast({
        title: 'Success',
        description: 'Backlog item created successfully'
      });
      
      resetForm();
      fetchBacklogItems();
    } catch (error: any) {
      toast({
        title: 'Error',
        description: 'Failed to create backlog item',
        variant: 'destructive'
      });
    }
  };

  const handleUpdate = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!editingItem || !formData.title.trim()) return;

    try {
      const response = await apiClient.updateBacklogItem(projectId, editingItem.id, {
        title: formData.title,
        description: formData.description || undefined,
        priority: formData.priority,
        ownerId: formData.owner_id || undefined,
        targetDate: formData.target_date || undefined
      });

      if (!response.success) {
        throw new Error(response.error || 'Failed to update backlog item');
      }
      
      toast({
        title: 'Success',
        description: 'Backlog item updated successfully'
      });
      
      setShowEditDialog(false);
      setEditingItem(null);
      resetForm();
      fetchBacklogItems();
    } catch (error: any) {
      toast({
        title: 'Error',
        description: 'Failed to update backlog item',
        variant: 'destructive'
      });
    }
  };

  const handleDelete = async (itemId: string) => {
    try {
      const response = await apiClient.deleteBacklogItem(projectId, itemId);
      
      if (!response.success) {
        throw new Error(response.error || 'Failed to delete backlog item');
      }
      
      toast({
        title: 'Success',
        description: 'Backlog item deleted successfully'
      });
      
      fetchBacklogItems();
    } catch (error: any) {
      toast({
        title: 'Error',
        description: 'Failed to delete backlog item',
        variant: 'destructive'
      });
    }
  };

  const handleMoveToMilestone = async () => {
    if (!movingItem || !selectedMilestone || !user) return;

    try {
      const response = await apiClient.moveBacklogToMilestone(projectId, movingItem.id, selectedMilestone);
      
      if (!response.success) {
        throw new Error(response.error || 'Failed to move item to milestone');
      }
      
      toast({
        title: 'Success',
        description: 'Item moved to milestone successfully'
      });
      
      setShowMoveDialog(false);
      setMovingItem(null);
      setSelectedMilestone('');
      fetchBacklogItems();
    } catch (error: any) {
      toast({
        title: 'Error',
        description: 'Failed to move item to milestone',
        variant: 'destructive'
      });
    }
  };

  const resetForm = () => {
    setFormData({
      title: '',
      description: '',
      priority: 'medium',
      owner_id: '',
      target_date: ''
    });
    setShowAddDialog(false);
  };

  const openEditDialog = (item: BacklogItem) => {
    setEditingItem(item);
    setFormData({
      title: item.title,
      description: item.description || '',
      priority: item.priority,
      owner_id: item.owner_id || '',
      target_date: item.target_date || ''
    });
    setShowEditDialog(true);
  };

  const openMoveDialog = (item: BacklogItem) => {
    setMovingItem(item);
    setShowMoveDialog(true);
  };

  // Multi-select functions
  const toggleSelectItem = (itemId: string) => {
    const newSelected = new Set(selectedItems);
    if (newSelected.has(itemId)) {
      newSelected.delete(itemId);
    } else {
      newSelected.add(itemId);
    }
    setSelectedItems(newSelected);
  };

  const selectAllItems = () => {
    if (selectedItems.size === filteredBacklogItems.length) {
      setSelectedItems(new Set());
    } else {
      setSelectedItems(new Set(filteredBacklogItems.map(item => item.id)));
    }
  };

  // Sync operations
  const handleImportFromJira = async () => {
    if (!integration) {
      toast({
        title: "Configuration Required",
        description: "Please configure Jira integration first",
        variant: "destructive"
      });
      return;
    }

    setIsSyncing(true);
    try {
      const token = getAuthToken();
      if (!token) {
        toast({
          title: "Authentication Required",
          description: "Please log in to sync",
          variant: "destructive"
        });
        return;
      }
      
      const response = await fetch(`/api/jira-service/projects/${projectId}/import-from-jira`, {
        method: 'POST',
        headers: {
          'Authorization': `Bearer ${token}`
        }
      });
      const result = await response.json();
      
      if (result.success) {
        const { imported, skipped, total } = result.data;
        toast({
          title: "Import Successful",
          description: `Imported ${imported} tasks from Jira (${skipped} already existed). Total: ${total} issues found.`
        });
        fetchSyncHistory();
        fetchIntegration();
        fetchBacklogItems();
      } else {
        toast({
          title: "Import Failed",
          description: result.error || "Failed to import from Jira",
          variant: "destructive"
        });
      }
    } catch (error) {
      toast({
        title: "Import Error",
        description: "Failed to import tasks from Jira",
        variant: "destructive"
      });
    } finally {
      setIsSyncing(false);
    }
  };


  const handleFullSync = async () => {
    if (!integration) {
      toast({
        title: "Configuration Required",
        description: "Please configure Jira integration first",
        variant: "destructive"
      });
      return;
    }

    setIsSyncing(true);
    try {
      const token = getAuthToken();
      if (!token) {
        toast({
          title: "Authentication Required",
          description: "Please log in to sync",
          variant: "destructive"
        });
        return;
      }
      
      const response = await fetch(`/api/jira-service/projects/${projectId}/full-sync`, {
        method: 'POST',
        headers: {
          'Authorization': `Bearer ${token}`
        }
      });
      const result = await response.json();
      
      if (result.success) {
        const { import: importData, export: exportData } = result.data;
        toast({
          title: "Full Sync Successful",
          description: `Imported ${importData.imported} tasks from Jira and exported ${exportData.exported} tasks to Jira.`
        });
        fetchSyncHistory();
        fetchIntegration();
        fetchBacklogItems();
      } else {
        toast({
          title: "Full Sync Failed",
          description: result.error || "Failed to perform full sync",
          variant: "destructive"
        });
      }
    } catch (error) {
      toast({
        title: "Sync Error",
        description: "Failed to perform full synchronization",
        variant: "destructive"
      });
    } finally {
      setIsSyncing(false);
    }
  };

  const handleExportToJira = async () => {
    if (!integration) {
      toast({
        title: "Configuration Required",
        description: "Please configure Jira integration first",
        variant: "destructive"
      });
      return;
    }

    setIsSyncing(true);
    try {
      const token = getAuthToken();
      if (!token) {
        toast({
          title: "Authentication Required",
          description: "Please log in to sync",
          variant: "destructive"
        });
        return;
      }
      
      const response = await fetch(`/api/jira-service/projects/${projectId}/export-to-jira`, {
        method: 'POST',
        headers: {
          'Authorization': `Bearer ${token}`
        }
      });
      const result = await response.json();
      
      if (result.success) {
        const { exported, total } = result.data;
        toast({
          title: "Export Successful",
          description: `Exported ${exported} tasks to Jira (${total} total tasks checked).`
        });
        fetchSyncHistory();
        fetchIntegration();
        fetchBacklogItems();
      } else {
        toast({
          title: "Export Failed",
          description: result.error || "Failed to export to Jira",
          variant: "destructive"
        });
      }
    } catch (error) {
      toast({
        title: "Export Error",
        description: "Failed to export tasks to Jira",
        variant: "destructive"
      });
    } finally {
      setIsSyncing(false);
    }
  };

  const getPriorityBadgeVariant = (priority: string) => {
    switch (priority) {
      case 'critical': return 'destructive';
      case 'high': return 'default';
      case 'medium': return 'secondary';
      case 'low': return 'outline';
      default: return 'outline';
    }
  };

  const getStakeholderName = (ownerId: string) => {
    const stakeholder = stakeholders.find(s => s.id === ownerId);
    return stakeholder?.name || 'Unknown';
  };

  const filteredBacklogItems = backlogItems.filter(item =>
    item.title.toLowerCase().includes(searchTerm.toLowerCase()) ||
    item.description?.toLowerCase().includes(searchTerm.toLowerCase())
  );

  const getSelectedItemsForExport = () => {
    return backlogItems.filter(item => selectedItems.has(item.id));
  };

  return (
    <div className="space-y-6">
      {/* Jira Task Sync Section */}
      <Card data-testid="card-jira-sync">
        <CardHeader>
          <CardTitle className="flex items-center justify-between">
            <div className="flex items-center gap-2">
              <Link className="h-5 w-5" />
              Jira Task Sync
            </div>
            <Dialog open={isConfigOpen} onOpenChange={setIsConfigOpen}>
              <DialogTrigger asChild>
                <Button variant="outline" size="sm" data-testid="button-configure-jira">
                  <Settings className="h-4 w-4 mr-2" />
                  Configure
                </Button>
              </DialogTrigger>
              <DialogContent className="max-w-2xl">
                <DialogHeader>
                  <DialogTitle>Configure Jira Integration</DialogTitle>
                </DialogHeader>
                <div className="space-y-4">
                  <Alert>
                    <AlertTriangle className="h-4 w-4" />
                    <AlertDescription>
                      You'll need to generate a Jira API token from your Atlassian account settings. 
                      Visit{' '}
                      <a 
                        href="https://id.atlassian.com/manage-profile/security/api-tokens" 
                        target="_blank" 
                        rel="noopener noreferrer"
                        className="text-primary underline"
                      >
                        Atlassian API Tokens
                      </a>
                      {' '}to create one.
                    </AlertDescription>
                  </Alert>
                  
                  <div className="grid grid-cols-2 gap-4">
                    <div>
                      <Label htmlFor="jira_base_url">Jira Base URL *</Label>
                      <Input
                        id="jira_base_url"
                        value={jiraConfig.jira_base_url}
                        onChange={(e) => setJiraConfig(prev => ({ ...prev, jira_base_url: e.target.value }))}
                        placeholder="https://yourcompany.atlassian.net"
                        data-testid="input-jira-url"
                      />
                    </div>
                    <div>
                      <Label htmlFor="jira_project_key">Project Key *</Label>
                      <Input
                        id="jira_project_key"
                        value={jiraConfig.jira_project_key}
                        onChange={(e) => setJiraConfig(prev => ({ ...prev, jira_project_key: e.target.value }))}
                        placeholder="PROJ"
                        data-testid="input-project-key"
                      />
                    </div>
                  </div>
                  
                  <div>
                    <Label htmlFor="jira_email">Email *</Label>
                    <Input
                      id="jira_email"
                      type="email"
                      value={jiraConfig.jira_email}
                      onChange={(e) => setJiraConfig(prev => ({ ...prev, jira_email: e.target.value }))}
                      placeholder="your-email@company.com"
                      data-testid="input-jira-email"
                    />
                  </div>
                  
                  <div>
                    <Label htmlFor="jira_api_token">API Token *</Label>
                    <Input
                      id="jira_api_token"
                      type="password"
                      value={jiraConfig.jira_api_token}
                      onChange={(e) => setJiraConfig(prev => ({ ...prev, jira_api_token: e.target.value }))}
                      placeholder="Your Jira API token"
                      data-testid="input-api-token"
                    />
                  </div>
                  
                  <div className="flex justify-end gap-2">
                    <Button variant="outline" onClick={() => setIsConfigOpen(false)}>
                      Cancel
                    </Button>
                    <Button onClick={saveConfiguration} data-testid="button-save-config">
                      Save Configuration
                    </Button>
                  </div>
                </div>
              </DialogContent>
            </Dialog>
          </CardTitle>
        </CardHeader>
        <CardContent>
          {!integration ? (
            <div className="text-center py-8">
              <Link className="h-12 w-12 mx-auto mb-4 opacity-50" />
              <h3 className="text-lg font-semibold mb-2">No Jira Integration</h3>
              <p className="text-muted-foreground mb-4">
                Configure Jira integration to enable bi-directional task synchronization
              </p>
              <Button onClick={() => setIsConfigOpen(true)} data-testid="button-setup-jira">
                Set up Jira Integration
              </Button>
            </div>
          ) : (
            <Tabs defaultValue="status" className="w-full">
              <TabsList className="grid w-full grid-cols-2">
                <TabsTrigger value="status">Status</TabsTrigger>
                <TabsTrigger value="history">Sync History</TabsTrigger>
              </TabsList>
              
              <TabsContent value="status" className="space-y-4">
                <div className="flex items-center justify-between p-4 border rounded-lg">
                  <div className="flex items-center gap-3">
                    <div className="flex items-center gap-2">
                      {connectionStatus === 'success' ? (
                        <CheckCircle className="h-5 w-5 text-green-500" />
                      ) : connectionStatus === 'error' ? (
                        <XCircle className="h-5 w-5 text-red-500" />
                      ) : (
                        <Clock className="h-5 w-5 text-gray-400" />
                      )}
                      <div>
                        <p className="font-medium">{integration.jira_project_key}</p>
                        <p className="text-sm text-muted-foreground">
                          {integration.jira_base_url}
                        </p>
                      </div>
                    </div>
                    <Button
                      variant="outline"
                      size="sm"
                      onClick={() => window.open(`${integration.jira_base_url}/browse/${integration.jira_project_key}`, '_blank')}
                      data-testid="button-open-jira"
                    >
                      <ExternalLink className="h-4 w-4 mr-2" />
                      Open in Jira
                    </Button>
                  </div>
                  <Button
                    variant="outline"
                    size="sm"
                    onClick={testConnection}
                    disabled={isTestingConnection}
                    data-testid="button-test-connection"
                  >
                    {isTestingConnection ? (
                      <>
                        <RefreshCw className="h-4 w-4 mr-2 animate-spin" />
                        Testing...
                      </>
                    ) : (
                      <>
                        <CheckCircle className="h-4 w-4 mr-2" />
                        Test Connection
                      </>
                    )}
                  </Button>
                </div>

                <div className="grid grid-cols-2 gap-4">
                  <div className="p-4 border rounded-lg">
                    <div className="flex items-center justify-between mb-2">
                      <Label>Sync Enabled</Label>
                      <Switch
                        checked={integration.sync_enabled}
                        disabled
                        data-testid="switch-sync-enabled"
                      />
                    </div>
                    <p className="text-sm text-muted-foreground">
                      Allow tasks to be synchronized with Jira
                    </p>
                  </div>
                  
                  <div className="p-4 border rounded-lg">
                    <div className="flex items-center justify-between mb-2">
                      <Label>Auto Sync</Label>
                      <Switch
                        checked={integration.auto_sync}
                        disabled
                        data-testid="switch-auto-sync"
                      />
                    </div>
                    <p className="text-sm text-muted-foreground">
                      Automatically sync changes to Jira
                    </p>
                  </div>
                </div>

                <div className="space-y-3">
                  <Separator />
                  <h3 className="font-medium text-sm">Sync Operations</h3>
                  <div className="grid grid-cols-3 gap-3">
                    <Button
                      variant="outline"
                      size="sm"
                      onClick={() => handleImportFromJira()}
                      disabled={isSyncing}
                      className="flex-1"
                      data-testid="button-import-from-jira"
                    >
                      {isSyncing ? (
                        <>
                          <RefreshCw className="h-4 w-4 mr-2 animate-spin" />
                          Syncing...
                        </>
                      ) : (
                        <>
                          <Clock className="h-4 w-4 mr-2" />
                          Import from Jira
                        </>
                      )}
                    </Button>
                    
                    <Button
                      variant="outline"
                      size="sm"
                      onClick={() => handleExportToJira()}
                      disabled={isSyncing}
                      className="flex-1"
                      data-testid="button-export-to-jira"
                    >
                      {isSyncing ? (
                        <>
                          <RefreshCw className="h-4 w-4 mr-2 animate-spin" />
                          Syncing...
                        </>
                      ) : (
                        <>
                          <ExternalLink className="h-4 w-4 mr-2" />
                          Export to Jira
                        </>
                      )}
                    </Button>
                    
                    <Button
                      variant="default"
                      size="sm"
                      onClick={() => handleFullSync()}
                      disabled={isSyncing}
                      className="flex-1"
                      data-testid="button-full-sync"
                    >
                      {isSyncing ? (
                        <>
                          <RefreshCw className="h-4 w-4 mr-2 animate-spin" />
                          Syncing...
                        </>
                      ) : (
                        <>
                          <RefreshCw className="h-4 w-4 mr-2" />
                          Full Sync
                        </>
                      )}
                    </Button>
                  </div>
                  <p className="text-xs text-muted-foreground">
                    <strong>Import from Jira:</strong> Brings your Jira issues (SAG-1, SAG-2, etc.) into this project's backlog<br />
                    <strong>Export to Jira:</strong> Sends selected project tasks to Jira as new issues<br />
                    <strong>Full Sync:</strong> Two-way synchronization between project and Jira
                  </p>
                </div>

                {integration.last_sync && (
                  <div className="p-4 border rounded-lg">
                    <p className="text-sm text-muted-foreground">
                      Last sync: {new Date(integration.last_sync).toLocaleString()}
                    </p>
                  </div>
                )}
              </TabsContent>
              
              <TabsContent value="history" className="space-y-4">
                <div className="space-y-2">
                  {syncHistory.length > 0 ? (
                    syncHistory.slice(0, 10).map((entry) => (
                      <div key={entry.id} className="flex items-center justify-between p-3 border rounded-lg">
                        <div className="flex items-center gap-3">
                          {entry.status === 'success' ? (
                            <CheckCircle className="h-4 w-4 text-green-500" />
                          ) : entry.status === 'error' ? (
                            <XCircle className="h-4 w-4 text-red-500" />
                          ) : (
                            <Clock className="h-4 w-4 text-yellow-500" />
                          )}
                          <div>
                            <p className="font-medium text-sm">
                              {entry.operation} {entry.jira_issue_key ? `(${entry.jira_issue_key})` : ''}
                            </p>
                            <p className="text-xs text-muted-foreground">
                              {new Date(entry.created_at).toLocaleString()}
                            </p>
                            {entry.error_message && (
                              <p className="text-xs text-red-500 mt-1">{entry.error_message}</p>
                            )}
                          </div>
                        </div>
                        <Badge variant={entry.status === 'success' ? 'default' : 'destructive'}>
                          {entry.status}
                        </Badge>
                      </div>
                    ))
                  ) : (
                    <div className="text-center py-8">
                      <History className="h-12 w-12 mx-auto mb-4 opacity-50" />
                      <p className="text-muted-foreground">No sync history available</p>
                    </div>
                  )}
                </div>
              </TabsContent>
            </Tabs>
          )}
        </CardContent>
      </Card>

      {/* Search and Backlog Section */}
      <div className="flex items-center justify-between">
        <div>
          <h2 className="text-2xl font-bold">Task Backlog</h2>
          <p className="text-muted-foreground">Manage your project backlog and move items to milestones</p>
        </div>
        <div className="flex items-center gap-2">
          <Dialog open={showAddDialog} onOpenChange={setShowAddDialog}>
            <DialogTrigger asChild>
              <Button onClick={() => setShowAddDialog(true)}>
                <Plus className="h-4 w-4 mr-2" />
                Add Backlog Item
              </Button>
            </DialogTrigger>
            <DialogContent className="sm:max-w-[600px]">
            <DialogHeader>
              <DialogTitle>Add Backlog Item</DialogTitle>
            </DialogHeader>
            <form onSubmit={handleSubmit} className="space-y-4">
              <div>
                <Label htmlFor="title">Title *</Label>
                <Input
                  id="title"
                  value={formData.title}
                  onChange={(e) => setFormData({ ...formData, title: e.target.value })}
                  placeholder="Enter item title"
                  required
                />
              </div>
              <div>
                <Label htmlFor="description">Description</Label>
                <Textarea
                  id="description"
                  value={formData.description}
                  onChange={(e) => setFormData({ ...formData, description: e.target.value })}
                  placeholder="Enter item description"
                  rows={3}
                />
              </div>
              <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div>
                  <Label htmlFor="priority">Priority</Label>
                  <SimpleSelect
                    value={formData.priority}
                    onValueChange={(value) => setFormData({ ...formData, priority: value })}
                    placeholder="Select priority"
                  >
                    {priorityOptions.map(option => (
                      <SimpleSelectItem key={option.value} value={option.value}>
                        {option.label}
                      </SimpleSelectItem>
                    ))}
                  </SimpleSelect>
                </div>
                <div>
                  <Label htmlFor="owner">Owner</Label>
                  <SimpleSelect
                    value={formData.owner_id}
                    onValueChange={(value) => setFormData({ ...formData, owner_id: value })}
                    placeholder="Select owner"
                  >
                    <SimpleSelectItem value="">No owner assigned</SimpleSelectItem>
                    {stakeholders.map(stakeholder => (
                      <SimpleSelectItem key={stakeholder.id} value={stakeholder.id}>
                        {stakeholder.name}
                      </SimpleSelectItem>
                    ))}
                  </SimpleSelect>
                </div>
              </div>
              <div>
                <Label htmlFor="target_date">Target Date</Label>
                <Input
                  id="target_date"
                  type="date"
                  value={formData.target_date}
                  onChange={(e) => setFormData({ ...formData, target_date: e.target.value })}
                />
              </div>
              <div className="flex justify-end space-x-2">
                <Button type="button" variant="outline" onClick={resetForm}>
                  Cancel
                </Button>
                <Button type="submit">Add Item</Button>
              </div>
            </form>
            </DialogContent>
          </Dialog>
        </div>
      </div>

      {/* Jira Integration Section */}
      {!integration ? (
        <Card>
          <CardContent className="text-center py-8">
            <Link className="h-12 w-12 mx-auto mb-4 opacity-50" />
            <h3 className="text-lg font-semibold mb-2">No Jira Integration</h3>
            <p className="text-muted-foreground mb-4">
              Configure Jira integration to enable bi-directional task synchronization
            </p>
            <Button onClick={() => setIsConfigOpen(true)} data-testid="button-setup-jira">
              Set up Jira Integration
            </Button>
          </CardContent>
        </Card>
      ) : (
        <Card data-testid="card-jira-sync">
          <CardHeader>
            <CardTitle className="flex items-center gap-2">
              <Link className="h-5 w-5" />
              Jira Task Sync
            </CardTitle>
          </CardHeader>
          <CardContent>
            <Tabs defaultValue="status" className="w-full">
              <TabsList className="grid w-full grid-cols-2">
                <TabsTrigger value="status">Status</TabsTrigger>
                <TabsTrigger value="history">Sync History</TabsTrigger>
              </TabsList>
              
              <TabsContent value="status" className="space-y-4">
                <div className="flex items-center justify-between p-4 border rounded-lg">
                  <div className="flex items-center gap-3">
                    <div className="flex items-center gap-2">
                      {connectionStatus === 'success' ? (
                        <CheckCircle className="h-5 w-5 text-green-500" />
                      ) : connectionStatus === 'error' ? (
                        <XCircle className="h-5 w-5 text-red-500" />
                      ) : (
                        <Clock className="h-5 w-5 text-gray-400" />
                      )}
                      <div>
                        <p className="font-medium">{integration.jira_project_key}</p>
                        <p className="text-sm text-muted-foreground">
                          {integration.jira_base_url}
                        </p>
                      </div>
                    </div>
                    <Button
                      variant="outline"
                      size="sm"
                      onClick={() => window.open(`${integration.jira_base_url}/browse/${integration.jira_project_key}`, '_blank')}
                      data-testid="button-open-jira"
                    >
                      <ExternalLink className="h-4 w-4 mr-2" />
                      Open in Jira
                    </Button>
                  </div>
                  <Button
                    variant="outline"
                    size="sm"
                    onClick={testConnection}
                    disabled={isTestingConnection}
                    data-testid="button-test-connection"
                  >
                    {isTestingConnection ? (
                      <>
                        <RefreshCw className="h-4 w-4 mr-2 animate-spin" />
                        Testing...
                      </>
                    ) : (
                      <>
                        <CheckCircle className="h-4 w-4 mr-2" />
                        Test Connection
                      </>
                    )}
                  </Button>
                </div>

                <div className="grid grid-cols-2 gap-4">
                  <div className="p-4 border rounded-lg">
                    <div className="flex items-center justify-between mb-2">
                      <Label>Sync Enabled</Label>
                      <Switch
                        checked={integration.sync_enabled}
                        disabled
                        data-testid="switch-sync-enabled"
                      />
                    </div>
                    <p className="text-sm text-muted-foreground">
                      Allow tasks to be synchronized with Jira
                    </p>
                  </div>
                  
                  <div className="p-4 border rounded-lg">
                    <div className="flex items-center justify-between mb-2">
                      <Label>Auto Sync</Label>
                      <Switch
                        checked={integration.auto_sync}
                        disabled
                        data-testid="switch-auto-sync"
                      />
                    </div>
                    <p className="text-sm text-muted-foreground">
                      Automatically sync changes to Jira
                    </p>
                  </div>
                </div>

                <Separator />

                <div className="space-y-4">
                  <div className="flex items-center gap-2">
                    <Settings className="h-5 w-5" />
                    <h4 className="font-medium">Quick Actions</h4>
                  </div>
                  <div className="flex flex-wrap gap-2">
                    <Button onClick={() => setIsConfigOpen(true)} variant="outline" size="sm">
                      <Settings className="h-4 w-4 mr-2" />
                      Configure
                    </Button>
                  </div>
                </div>
              </TabsContent>
              
              <TabsContent value="history" className="space-y-4">
                <div className="space-y-2">
                  {syncHistory.length === 0 ? (
                    <div className="text-center py-8 text-muted-foreground">
                      <History className="h-12 w-12 mx-auto mb-4 opacity-50" />
                      <p>No sync history yet</p>
                      <p className="text-sm">Sync operations will appear here</p>
                    </div>
                  ) : (
                    syncHistory.map((entry) => (
                      <div key={entry.id} className="flex items-center justify-between p-3 border rounded-lg">
                        <div className="flex items-center gap-3">
                          <div className={`h-2 w-2 rounded-full ${
                            entry.status === 'success' ? 'bg-green-500' :
                            entry.status === 'error' ? 'bg-red-500' : 'bg-yellow-500'
                          }`} />
                          <div>
                            <p className="text-sm font-medium">
                              {entry.operation === 'import' ? 'Import from' : 'Export to'} Jira
                            </p>
                            <p className="text-xs text-muted-foreground">
                              {new Date(entry.created_at).toLocaleString()}
                            </p>
                          </div>
                        </div>
                        <div className="flex items-center gap-2">
                          {entry.jira_issue_key && (
                            <Badge variant="outline">{entry.jira_issue_key}</Badge>
                          )}
                          <Badge variant={entry.status === 'success' ? 'default' : 'destructive'}>
                            {entry.status}
                          </Badge>
                        </div>
                      </div>
                    ))
                  )}
                </div>
              </TabsContent>
            </Tabs>
          </CardContent>
        </Card>
      )}

      {/* Search and Multi-select */}
      <div className="flex items-center gap-4">
        <Input
          placeholder="Search backlog items..."
          value={searchTerm}
          onChange={(e) => setSearchTerm(e.target.value)}
          className="max-w-sm"
        />
        {filteredBacklogItems.length > 0 && (
          <Button
            variant="outline"
            size="sm"
            onClick={selectAllItems}
            className="flex items-center gap-1"
            data-testid="button-select-all"
          >
            {selectedItems.size === filteredBacklogItems.length ? (
              <CheckSquare className="h-4 w-4" />
            ) : (
              <Square className="h-4 w-4" />
            )}
            {selectedItems.size === filteredBacklogItems.length ? 'Unselect All' : 'Select All'} ({filteredBacklogItems.length})
          </Button>
        )}
        {selectedItems.size > 0 && (
          <span className="text-sm text-muted-foreground">
            {selectedItems.size} items selected
          </span>
        )}
      </div>

      <div className="grid gap-4">
        {filteredBacklogItems.map((item) => (
          <Card key={item.id} className={selectedItems.has(item.id) ? 'ring-2 ring-primary' : ''}>
            <CardHeader>
              <div className="flex items-start justify-between">
                <div className="flex items-start gap-3 flex-1">
                  <button
                    onClick={() => toggleSelectItem(item.id)}
                    className="mt-1 hover:bg-muted rounded p-1 transition-colors"
                    data-testid={`checkbox-${item.id}`}
                  >
                    {selectedItems.has(item.id) ? (
                      <CheckSquare className="h-4 w-4 text-primary" />
                    ) : (
                      <Square className="h-4 w-4 text-muted-foreground" />
                    )}
                  </button>
                  <div className="flex-1">
                    <div className="flex items-center gap-2">
                      <CardTitle className="text-lg">{item.title}</CardTitle>
                      {item.jira_issue_key && (
                        <Badge variant="secondary" className="text-xs">
                          {item.jira_issue_key}
                        </Badge>
                      )}
                      {item.jira_synced && (
                        <Badge variant="outline" className="text-xs bg-blue-50 border-blue-200 text-blue-700">
                          Imported from Jira
                        </Badge>
                      )}
                    </div>
                    {item.description && (
                      <p className="text-sm text-muted-foreground mt-1">{item.description}</p>
                    )}
                    <div className="flex flex-wrap items-center gap-2 mt-3">
                      <Badge variant={getPriorityBadgeVariant(item.priority)}>
                        {item.priority}
                      </Badge>
                      {item.source_type === 'action_item' && (
                        <Badge variant="outline">From Discussion</Badge>
                      )}
                      {item.source_type === 'retrospective' && (
                        <Badge variant="outline">Converted from Retrospective</Badge>
                      )}
                      {item.source_type === 'jira' && !item.jira_synced && (
                        <Badge variant="outline">From Jira</Badge>
                      )}
                    {item.target_date && (
                      <div className="text-xs text-muted-foreground flex items-center gap-1">
                        <Calendar className="h-3 w-3" />
                        {new Date(item.target_date).toLocaleDateString()}
                      </div>
                    )}
                    {item.owner_id && (
                      <div className="text-xs text-muted-foreground flex items-center gap-1">
                        <User className="h-3 w-3" />
                        {getStakeholderName(item.owner_id)}
                      </div>
                      )}
                    </div>
                  </div>
                </div>
                <div className="flex items-center gap-1">
                  <Button
                    variant="outline"
                    size="sm"
                    onClick={() => openMoveDialog(item)}
                  >
                    <ArrowRight className="h-4 w-4 mr-1" />
                    Move to Milestone
                  </Button>
                  <Button
                    variant="outline"
                    size="sm"
                    onClick={() => openEditDialog(item)}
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
                        <AlertDialogTitle>Delete Backlog Item</AlertDialogTitle>
                        <AlertDialogDescription>
                          Are you sure you want to delete this backlog item? This action cannot be undone.
                        </AlertDialogDescription>
                      </AlertDialogHeader>
                      <AlertDialogFooter>
                        <AlertDialogCancel>Cancel</AlertDialogCancel>
                        <AlertDialogAction onClick={() => handleDelete(item.id)}>
                          Delete
                        </AlertDialogAction>
                      </AlertDialogFooter>
                    </AlertDialogContent>
                  </AlertDialog>
                </div>
              </div>
            </CardHeader>
          </Card>
        ))}
        
        {filteredBacklogItems.length === 0 && (
          <Card>
            <CardContent className="text-center py-8">
              <p className="text-muted-foreground">
                {searchTerm ? 'No backlog items found matching your search.' : 'No backlog items yet. Create your first item to get started.'}
              </p>
            </CardContent>
          </Card>
        )}
      </div>

      {/* Edit Dialog */}
      <Dialog open={showEditDialog} onOpenChange={setShowEditDialog}>
        <DialogContent className="sm:max-w-[600px]">
          <DialogHeader>
            <DialogTitle>Edit Backlog Item</DialogTitle>
          </DialogHeader>
          <form onSubmit={handleUpdate} className="space-y-4">
            <div>
              <Label htmlFor="edit-title">Title *</Label>
              <Input
                id="edit-title"
                value={formData.title}
                onChange={(e) => setFormData({ ...formData, title: e.target.value })}
                placeholder="Enter item title"
                required
              />
            </div>
            <div>
              <Label htmlFor="edit-description">Description</Label>
              <Textarea
                id="edit-description"
                value={formData.description}
                onChange={(e) => setFormData({ ...formData, description: e.target.value })}
                placeholder="Enter item description"
                rows={3}
              />
            </div>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <Label htmlFor="edit-priority">Priority</Label>
                <SimpleSelect
                  value={formData.priority}
                  onValueChange={(value) => setFormData({ ...formData, priority: value })}
                  placeholder="Select priority"
                >
                  {priorityOptions.map(option => (
                    <SimpleSelectItem key={option.value} value={option.value}>
                      {option.label}
                    </SimpleSelectItem>
                  ))}
                </SimpleSelect>
              </div>
              <div>
                <Label htmlFor="edit-owner">Owner</Label>
                <SimpleSelect
                  value={formData.owner_id}
                  onValueChange={(value) => setFormData({ ...formData, owner_id: value })}
                  placeholder="Select owner"
                >
                  <SimpleSelectItem value="">No owner assigned</SimpleSelectItem>
                  {stakeholders.map(stakeholder => (
                    <SimpleSelectItem key={stakeholder.id} value={stakeholder.id}>
                      {stakeholder.name}
                    </SimpleSelectItem>
                  ))}
                </SimpleSelect>
              </div>
            </div>
            <div>
              <Label htmlFor="edit-target-date">Target Date</Label>
              <Input
                id="edit-target-date"
                type="date"
                value={formData.target_date}
                onChange={(e) => setFormData({ ...formData, target_date: e.target.value })}
              />
            </div>
            <div className="flex justify-end space-x-2">
              <Button type="button" variant="outline" onClick={() => setShowEditDialog(false)}>
                Cancel
              </Button>
              <Button type="submit">Update Item</Button>
            </div>
          </form>
        </DialogContent>
      </Dialog>

      {/* Move to Milestone Dialog */}
      <Dialog open={showMoveDialog} onOpenChange={setShowMoveDialog}>
        <DialogContent>
          <DialogHeader>
            <DialogTitle>Move to Milestone</DialogTitle>
          </DialogHeader>
          <div className="space-y-4">
            <p className="text-sm text-muted-foreground">
              Select a milestone to move "{movingItem?.title}" to:
            </p>
            <div>
              <Label htmlFor="milestone">Milestone</Label>
              <SimpleSelect
                value={selectedMilestone}
                onValueChange={setSelectedMilestone}
                placeholder="Select milestone"
              >
                {milestones.map(milestone => (
                  <SimpleSelectItem key={milestone.id} value={milestone.id}>
                    {milestone.name}
                  </SimpleSelectItem>
                ))}
              </SimpleSelect>
            </div>
            <div className="flex justify-end space-x-2">
              <Button 
                type="button" 
                variant="outline" 
                onClick={() => setShowMoveDialog(false)}
              >
                Cancel
              </Button>
              <Button 
                onClick={handleMoveToMilestone}
                disabled={!selectedMilestone}
              >
                Move to Milestone
              </Button>
            </div>
          </div>
        </DialogContent>
      </Dialog>


    </div>
  );
}
