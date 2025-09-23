import React from 'react';
import { useParams } from 'wouter';
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs';
import { MonthlyGanttView } from './MonthlyGanttView';
import { YearlyGanttView } from './YearlyGanttView';

export function RoadmapView() {
  const { id } = useParams();

  return (
    <div className="space-y-6 p-6">
      {/* Simple Header without toolbar */}
      <div>
        <h1 className="text-3xl font-bold text-foreground">Project Roadmap</h1>
        <p className="text-text-muted mt-1">Strategic timeline view of milestones and deliverables</p>
      </div>

      {/* Tabbed Interface */}
      <Tabs defaultValue="monthly" className="w-full">
        <TabsList className="grid w-full grid-cols-2 max-w-lg">
          <TabsTrigger value="monthly">Monthly View</TabsTrigger>
          <TabsTrigger value="yearly">Yearly View</TabsTrigger>
        </TabsList>
        
        <TabsContent value="monthly" className="mt-6">
          <MonthlyGanttView projectId={id!} />
        </TabsContent>
        
        <TabsContent value="yearly" className="mt-6">
          <YearlyGanttView projectId={id!} />
        </TabsContent>
      </Tabs>
    </div>
  );
}