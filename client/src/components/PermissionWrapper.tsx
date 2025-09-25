import React from 'react';
import { useModulePermissions, ModuleName } from '@/hooks/useModulePermissions';

interface PermissionWrapperProps {
  projectId: string;
  module: ModuleName;
  requiredPermission: 'read' | 'write';
  children: React.ReactNode;
  fallback?: React.ReactNode;
}

/**
 * PermissionWrapper - A component that conditionally renders children based on user permissions
 * 
 * This wrapper provides fine-grained permission control for individual UI elements like buttons,
 * forms, and actions. It's different from ModuleAccessWrapper which controls entire module access.
 * 
 * Use this component to:
 * - Hide action buttons for users with read-only access
 * - Show different content based on permission levels
 * - Enforce dynamic permission checking throughout the application
 * 
 * @param projectId - The project ID to check permissions for
 * @param module - The module name to check permissions for
 * @param requiredPermission - The minimum permission level required ('read' or 'write')
 * @param children - Content to render if user has sufficient permissions
 * @param fallback - Optional content to render if user lacks permissions
 */
export function PermissionWrapper({ 
  projectId, 
  module, 
  requiredPermission, 
  children, 
  fallback = null 
}: PermissionWrapperProps) {
  const { hasPermission, loading } = useModulePermissions(projectId);

  // Don't render anything while permissions are loading
  if (loading) {
    return null;
  }

  // Check if user has the required permission level
  const hasAccess = hasPermission(module, requiredPermission);

  // Render children if user has access, otherwise render fallback
  return hasAccess ? <>{children}</> : <>{fallback}</>;
}

// Convenience hook for checking write permissions
export function useCanWrite(projectId: string, module: ModuleName) {
  const { canWrite, loading } = useModulePermissions(projectId);
  return { canWrite: canWrite(module), loading };
}

// Convenience hook for checking read permissions  
export function useCanRead(projectId: string, module: ModuleName) {
  const { canRead, loading } = useModulePermissions(projectId);
  return { canRead: canRead(module), loading };
}