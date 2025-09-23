import React, { useEffect } from 'react';
import { useApiAuth } from '@/hooks/useApiAuth';
import { useLocation } from 'wouter';

interface AuthGuardProps {
  children: React.ReactNode;
  fallback?: React.ReactNode;
}

const AuthGuard: React.FC<AuthGuardProps> = ({ 
  children, 
  fallback = (
    <div className="min-h-screen flex items-center justify-center bg-background">
      <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
    </div>
  )
}) => {
  const { user, loading } = useApiAuth();
  const [, setLocation] = useLocation();

  useEffect(() => {
    if (!loading && !user) {
      // Redirect to auth page if user is not authenticated
      setLocation('/auth');
    }
  }, [user, loading, setLocation]);

  // Show loading spinner while checking authentication
  if (loading) {
    return <>{fallback}</>;
  }

  // Show fallback if no user (will redirect to auth)
  if (!user) {
    return <>{fallback}</>;
  }

  // Render children if user is authenticated
  return <>{children}</>;
};

export default AuthGuard;