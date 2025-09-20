import React, { useState, useEffect } from 'react';
import { Plus, Edit2, Trash2, ArrowRight, Calendar, User, CheckSquare, Square } from 'lucide-react';
import { Button } from '@/components/ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Badge } from '@/components/ui/badge';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { Textarea } from '@/components/ui/textarea';
import { Dialog, DialogContent, DialogDescription, DialogHeader, DialogTitle, DialogTrigger } from '@/components/ui/dialog';
import { AlertDialog, AlertDialogAction, AlertDialogCancel, AlertDialogContent, AlertDialogDescription, AlertDialogFooter, AlertDialogHeader, AlertDialogTitle, AlertDialogTrigger } from '@/components/ui/alert-dialog';
import { SimpleSelect, SimpleSelectItem } from '@/components/ui/simple-select';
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
  }, [projectId]);

  const fetchBacklogItems = async () => {
    try {
      const response = await apiClient.getBacklog(projectId);
      if (!response.success) {
        throw new Error(response.error || 'Failed to fetch backlog items');
      }
      setBacklogItems(response.data?.items || []);
    } catch (error: any) {
      toast({
        title: 'Error',
        description: 'Failed to fetch backlog items',
        variant: 'destructive'
      });
    }
  };

  const fetchStakeholders = async () => {
    try {
      const response = await apiClient.getStakeholders(projectId);
      if (!response.success) {
        throw new Error(response.error || 'Failed to fetch stakeholders');
      }
      setStakeholders(response.data?.stakeholders || []);
    } catch (error: any) {
      console.error('Error fetching stakeholders:', error);
    }
  };

  const fetchMilestones = async () => {
    try {
      const response = await apiClient.getMilestones(projectId);
      if (!response.success) {
        throw new Error(response.error || 'Failed to fetch milestones');
      }
      setMilestones(response.data || []);
    } catch (error: any) {
      console.error('Error fetching milestones:', error);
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

  const filteredBacklogItems = backlogItems.filter(item =>
    item.title.toLowerCase().includes(searchTerm.toLowerCase()) ||
    item.description.toLowerCase().includes(searchTerm.toLowerCase())
  );

  const getPriorityColor = (priority: string) => {
    switch (priority) {
      case 'critical': return 'bg-red-100 text-red-800';
      case 'high': return 'bg-orange-100 text-orange-800';
      case 'medium': return 'bg-yellow-100 text-yellow-800';
      case 'low': return 'bg-green-100 text-green-800';
      default: return 'bg-gray-100 text-gray-800';
    }
  };

  const getStakeholderName = (stakeholderId: string) => {
    const stakeholder = stakeholders.find(s => s.id === stakeholderId);
    return stakeholder ? stakeholder.name : 'Unassigned';
  };

  const formatDate = (dateString: string) => {
    if (!dateString) return 'No date set';
    return new Date(dateString).toLocaleDateString();
  };

  return (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <div>
          <h1 className="text-2xl font-bold">Task Backlog</h1>
          <p className="text-muted-foreground">Manage your project backlog and move items to milestones</p>
        </div>
        <div className="flex items-center gap-2">
          <Button 
            onClick={() => setShowAddDialog(true)} 
            className="flex items-center gap-2"
          >
            <Plus className="w-4 h-4" />
            Add Backlog Item
          </Button>
        </div>
      </div>

      <div className="flex items-center justify-between">
        <Input
          placeholder="Search backlog items..."
          value={searchTerm}
          onChange={(e) => setSearchTerm(e.target.value)}
          className="max-w-sm"
        />
        
        <div className="flex items-center gap-2">
          {selectedItems.size > 0 && (
            <div className="text-sm text-muted-foreground">
              {selectedItems.size} item{selectedItems.size !== 1 ? 's' : ''} selected
            </div>
          )}
        </div>
      </div>

      {/* Backlog Items */}
      <div className="space-y-4">
        {filteredBacklogItems.length === 0 ? (
          <div className="text-center py-12">
            <p className="text-muted-foreground">No backlog items yet. Create your first item to get started.</p>
          </div>
        ) : (
          <>
            <div className="flex items-center gap-2 mb-4">
              <Button
                variant="outline"
                size="sm"
                onClick={selectAllItems}
                className="flex items-center gap-2"
              >
                {selectedItems.size === filteredBacklogItems.length ? (
                  <CheckSquare className="w-4 h-4" />
                ) : (
                  <Square className="w-4 h-4" />
                )}
                {selectedItems.size === filteredBacklogItems.length ? 'Deselect All' : 'Select All'}
              </Button>
            </div>

            {filteredBacklogItems.map((item) => (
              <Card key={item.id} className="hover:bg-muted/50 transition-colors">
                <CardContent className="p-6">
                  <div className="flex items-start justify-between">
                    <div className="flex items-start gap-3 flex-1">
                      <div className="mt-1">
                        <input
                          type="checkbox"
                          checked={selectedItems.has(item.id)}
                          onChange={() => toggleSelectItem(item.id)}
                          className="rounded border-gray-300"
                        />
                      </div>
                      
                      <div className="space-y-2 flex-1">
                        <div className="flex items-center gap-2">
                          <h3 className="font-medium text-lg">{item.title}</h3>
                          <Badge className={getPriorityColor(item.priority)}>
                            {item.priority}
                          </Badge>
                        </div>
                        
                        {item.description && (
                          <p className="text-muted-foreground text-sm">{item.description}</p>
                        )}
                        
                        <div className="flex items-center gap-4 text-sm text-muted-foreground">
                          <div className="flex items-center gap-1">
                            <User className="w-4 h-4" />
                            {getStakeholderName(item.owner_id)}
                          </div>
                          <div className="flex items-center gap-1">
                            <Calendar className="w-4 h-4" />
                            {formatDate(item.target_date)}
                          </div>
                        </div>
                      </div>
                    </div>
                    
                    <div className="flex items-center gap-2 ml-4">
                      <Button
                        variant="ghost"
                        size="sm"
                        onClick={() => openEditDialog(item)}
                        className="text-muted-foreground hover:text-foreground"
                      >
                        <Edit2 className="w-4 h-4" />
                      </Button>
                      <Button
                        variant="ghost"
                        size="sm"
                        onClick={() => openMoveDialog(item)}
                        className="text-muted-foreground hover:text-foreground"
                      >
                        <ArrowRight className="w-4 h-4" />
                      </Button>
                      <AlertDialog>
                        <AlertDialogTrigger asChild>
                          <Button
                            variant="ghost"
                            size="sm"
                            className="text-muted-foreground hover:text-destructive"
                          >
                            <Trash2 className="w-4 h-4" />
                          </Button>
                        </AlertDialogTrigger>
                        <AlertDialogContent>
                          <AlertDialogHeader>
                            <AlertDialogTitle>Delete Backlog Item</AlertDialogTitle>
                            <AlertDialogDescription>
                              Are you sure you want to delete "{item.title}"? This action cannot be undone.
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
                </CardContent>
              </Card>
            ))}
          </>
        )}
      </div>

      {/* Add Dialog */}
      <Dialog open={showAddDialog} onOpenChange={setShowAddDialog}>
        <DialogContent>
          <DialogHeader>
            <DialogTitle>Add Backlog Item</DialogTitle>
            <DialogDescription>
              Create a new item for your project backlog
            </DialogDescription>
          </DialogHeader>
          <form onSubmit={handleSubmit} className="space-y-4">
            <div>
              <Label htmlFor="title">Title *</Label>
              <Input
                id="title"
                value={formData.title}
                onChange={(e) => setFormData(prev => ({ ...prev, title: e.target.value }))}
                placeholder="Enter item title"
                required
              />
            </div>
            <div>
              <Label htmlFor="description">Description</Label>
              <Textarea
                id="description"
                value={formData.description}
                onChange={(e) => setFormData(prev => ({ ...prev, description: e.target.value }))}
                placeholder="Enter item description"
                rows={3}
              />
            </div>
            <div className="grid grid-cols-2 gap-4">
              <div>
                <Label htmlFor="priority">Priority</Label>
                <SimpleSelect
                  value={formData.priority}
                  onValueChange={(value) => setFormData(prev => ({ ...prev, priority: value }))}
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
                  onValueChange={(value) => setFormData(prev => ({ ...prev, owner_id: value }))}
                >
                  <SimpleSelectItem value="">Unassigned</SimpleSelectItem>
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
                onChange={(e) => setFormData(prev => ({ ...prev, target_date: e.target.value }))}
              />
            </div>
            <div className="flex justify-end space-x-2">
              <Button type="button" variant="outline" onClick={resetForm}>
                Cancel
              </Button>
              <Button type="submit">Create Item</Button>
            </div>
          </form>
        </DialogContent>
      </Dialog>

      {/* Edit Dialog */}
      <Dialog open={showEditDialog} onOpenChange={setShowEditDialog}>
        <DialogContent>
          <DialogHeader>
            <DialogTitle>Edit Backlog Item</DialogTitle>
            <DialogDescription>
              Update the details of your backlog item
            </DialogDescription>
          </DialogHeader>
          <form onSubmit={handleUpdate} className="space-y-4">
            <div>
              <Label htmlFor="edit_title">Title *</Label>
              <Input
                id="edit_title"
                value={formData.title}
                onChange={(e) => setFormData(prev => ({ ...prev, title: e.target.value }))}
                placeholder="Enter item title"
                required
              />
            </div>
            <div>
              <Label htmlFor="edit_description">Description</Label>
              <Textarea
                id="edit_description"
                value={formData.description}
                onChange={(e) => setFormData(prev => ({ ...prev, description: e.target.value }))}
                placeholder="Enter item description"
                rows={3}
              />
            </div>
            <div className="grid grid-cols-2 gap-4">
              <div>
                <Label htmlFor="edit_priority">Priority</Label>
                <SimpleSelect
                  value={formData.priority}
                  onValueChange={(value) => setFormData(prev => ({ ...prev, priority: value }))}
                >
                  {priorityOptions.map(option => (
                    <SimpleSelectItem key={option.value} value={option.value}>
                      {option.label}
                    </SimpleSelectItem>
                  ))}
                </SimpleSelect>
              </div>
              <div>
                <Label htmlFor="edit_owner">Owner</Label>
                <SimpleSelect
                  value={formData.owner_id}
                  onValueChange={(value) => setFormData(prev => ({ ...prev, owner_id: value }))}
                >
                  <SimpleSelectItem value="">Unassigned</SimpleSelectItem>
                  {stakeholders.map(stakeholder => (
                    <SimpleSelectItem key={stakeholder.id} value={stakeholder.id}>
                      {stakeholder.name}
                    </SimpleSelectItem>
                  ))}
                </SimpleSelect>
              </div>
            </div>
            <div>
              <Label htmlFor="edit_target_date">Target Date</Label>
              <Input
                id="edit_target_date"
                type="date"
                value={formData.target_date}
                onChange={(e) => setFormData(prev => ({ ...prev, target_date: e.target.value }))}
              />
            </div>
            <div className="flex justify-end space-x-2">
              <Button 
                type="button" 
                variant="outline" 
                onClick={() => {
                  setShowEditDialog(false);
                  setEditingItem(null);
                  resetForm();
                }}
              >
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
            <DialogDescription>
              Move "{movingItem?.title}" to a milestone
            </DialogDescription>
          </DialogHeader>
          <div className="space-y-4">
            <div>
              <Label htmlFor="milestone">Select Milestone</Label>
              <SimpleSelect
                value={selectedMilestone}
                onValueChange={setSelectedMilestone}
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