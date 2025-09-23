import React, { useState, useEffect } from 'react';
import { apiClient } from '@/services/api';
import { Badge } from '@/components/ui/badge';
import { Building2, AlertCircle } from 'lucide-react';

interface ProjectBadgeProps {
  projectId: string;
  variant?: 'default' | 'outline' | 'secondary';
  size?: 'sm' | 'md' | 'lg';
}

interface Project {
  id: string;
  name: string;
  status: string;
}

export function ProjectBadge({ projectId, variant = 'secondary', size = 'md' }: ProjectBadgeProps) {
  const [project, setProject] = useState<Project | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (projectId) {
      fetchProject();
    }
  }, [projectId]);

  const fetchProject = async () => {
    try {
      setLoading(true);
      const response = await apiClient.getProject(projectId);
      
      if (response.success && response.data) {
        setProject(response.data);
      }
    } catch (error) {
      console.error('Error fetching project for badge:', error);
    } finally {
      setLoading(false);
    }
  };

  const getStatusColor = (status: string) => {
    switch (status) {
      case 'completed': return 'text-emerald-600 bg-emerald-50 border-emerald-200';
      case 'in_progress': return 'text-blue-600 bg-blue-50 border-blue-200';
      case 'planning': return 'text-amber-600 bg-amber-50 border-amber-200';
      case 'on_hold': return 'text-gray-600 bg-gray-50 border-gray-200';
      default: return 'text-blue-600 bg-blue-50 border-blue-200';
    }
  };

  const getSizeClasses = () => {
    switch (size) {
      case 'sm': return 'text-xs px-2 py-1';
      case 'lg': return 'text-base px-4 py-2';
      default: return 'text-sm px-3 py-1.5';
    }
  };

  if (loading) {
    return (
      <div className={`inline-flex items-center gap-2 rounded-md border bg-muted/50 ${getSizeClasses()}`}>
        <div className="w-3 h-3 animate-pulse bg-muted-foreground/30 rounded"></div>
        <span className="text-muted-foreground">Loading...</span>
      </div>
    );
  }

  if (!project) {
    return (
      <div className={`inline-flex items-center gap-2 rounded-md border border-red-200 bg-red-50 ${getSizeClasses()}`}>
        <AlertCircle className="w-3 h-3 text-red-600" />
        <span className="text-red-600 font-medium">Project not found</span>
      </div>
    );
  }

  return (
    <div className={`inline-flex items-center gap-2 rounded-md border ${getStatusColor(project.status)} ${getSizeClasses()}`}>
      <Building2 className="w-3 h-3" />
      <div className="flex flex-col">
        <span className="font-medium leading-tight">
          {project.name.length > 30 ? `${project.name.substring(0, 30)}...` : project.name}
        </span>
        {size !== 'sm' && (
          <span className="text-xs opacity-75 leading-tight">
            {project.status.replace('_', ' ')} • ID: {project.id.substring(0, 8)}
          </span>
        )}
      </div>
    </div>
  );
}