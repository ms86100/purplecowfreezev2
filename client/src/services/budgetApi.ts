import { apiRequest } from '@/lib/queryClient';

// Environment-aware API service for budget management
class BudgetApiService {

  private async makeRequest(endpoint: string, options: RequestInit & { data?: any } = {}): Promise<any> {
    try {
      const method = options.method || 'GET';
      const requestData = options.data;
      
      const response = await apiRequest(method as 'GET' | 'POST' | 'PUT' | 'DELETE', endpoint, requestData);
      
      if (!response.ok) {
        throw new Error(`HTTP ${response.status}: ${response.statusText}`);
      }
      
      const responseData = await response.json();
      
      if (responseData && !responseData.success) {
        throw new Error(responseData.error || 'API request failed');
      }
      
      return responseData;
    } catch (error) {
      console.error('❌ Budget API Error:', {
        error: (error as Error).message || error,
        endpoint
      });
      throw error;
    }
  }

  // Budget operations
  async getProjectBudget(projectId: string) {
    return this.makeRequest(`/api/budget-service/projects/${projectId}/budget`);
  }

  async createOrUpdateBudget(projectId: string, budgetData: any) {
    return this.makeRequest(`/api/budget-service/projects/${projectId}/budget`, {
      method: 'POST',
      data: budgetData,
    });
  }

  // Budget categories
  async createBudgetCategory(projectId: string, categoryData: any) {
    return this.makeRequest(`/api/budget-service/projects/${projectId}/categories`, {
      method: 'POST',
      data: categoryData,
    });
  }

  // Update budget category
  async updateBudgetCategory(projectId: string, categoryId: string, categoryData: any) {
    return this.makeRequest(`/api/budget-service/projects/${projectId}/categories/${categoryId}`, {
      method: 'PUT',
      data: categoryData,
    });
  }

  // Delete budget category
  async deleteBudgetCategory(projectId: string, categoryId: string) {
    return this.makeRequest(`/api/budget-service/projects/${projectId}/categories/${categoryId}`, {
      method: 'DELETE',
    });
  }

  // Spending entries
  async createSpendingEntry(projectId: string, spendingData: any) {
    return this.makeRequest(`/api/budget-service/projects/${projectId}/spending`, {
      method: 'POST',
      data: spendingData,
    });
  }

  // Update spending entry
  async updateSpendingEntry(projectId: string, spendingId: string, spendingData: any) {
    return this.makeRequest(`/api/budget-service/projects/${projectId}/spending/${spendingId}`, {
      method: 'PUT',
      data: spendingData,
    });
  }

  // Delete spending entry
  async deleteSpendingEntry(projectId: string, spendingId: string) {
    return this.makeRequest(`/api/budget-service/projects/${projectId}/spending/${spendingId}`, {
      method: 'DELETE',
    });
  }

  // Budget types
  async getBudgetTypes() {
    return this.makeRequest('/api/budget-service/budget-types');
  }
}

export const budgetApi = new BudgetApiService();