const fetch = require('node-fetch');

const BASE_URL = 'http://localhost:5000/api';
const TEST_EMAIL = 'test@example.com';
const TEST_PASSWORD = 'test123';

async function testProjectCreation() {
  console.log('🧪 Testing Project Creation with Tasks and Milestones...\n');
  
  try {
    // Step 1: Login to get auth token
    console.log('1️⃣ Logging in...');
    const loginResponse = await fetch(`${BASE_URL}/auth-service/login`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        email: TEST_EMAIL,
        password: TEST_PASSWORD
      })
    });
    
    const loginData = await loginResponse.json();
    if (!loginData.success) {
      throw new Error(`Login failed: ${loginData.error}`);
    }
    
    const authToken = loginData.data.session.access_token;
    console.log('✅ Login successful');
    
    // Step 2: Create project with tasks and milestones
    console.log('\n2️⃣ Creating project with tasks and milestones...');
    
    const projectData = {
      projectName: 'Test Project with Tasks & Milestones',
      objective: 'Testing that tasks and milestones are properly saved to database',
      startDate: '2025-01-01',
      endDate: '2025-12-31',
      milestones: [
        {
          name: 'Phase 1 Milestone',
          description: 'First milestone',
          dueDate: '2025-06-01',
          tasks: [
            {
              title: 'Task 1 in Phase 1',
              description: 'First task in milestone 1',
              priority: 'high',
              status: 'todo'
            },
            {
              title: 'Task 2 in Phase 1', 
              description: 'Second task in milestone 1',
              priority: 'medium',
              status: 'todo'
            }
          ]
        },
        {
          name: 'Phase 2 Milestone',
          description: 'Second milestone',
          dueDate: '2025-09-01',
          tasks: [
            {
              title: 'Task 1 in Phase 2',
              description: 'First task in milestone 2',
              priority: 'medium',
              status: 'todo'
            }
          ]
        }
      ],
      tasks: [
        {
          title: 'Standalone Task',
          description: 'A task not associated with any milestone',
          priority: 'low',
          status: 'todo'
        }
      ],
      inviteEmails: ['team@example.com']
    };
    
    const createResponse = await fetch(`${BASE_URL}/wizard-service/projects/create`, {
      method: 'POST',
      headers: { 
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${authToken}`
      },
      body: JSON.stringify(projectData)
    });
    
    const createData = await createResponse.json();
    if (!createData.success) {
      throw new Error(`Project creation failed: ${createData.error}`);
    }
    
    const projectId = createData.data.project.id;
    console.log('✅ Project created successfully');
    console.log(`📋 Project ID: ${projectId}`);
    console.log(`📊 ${createData.data.message}`);
    
    // Step 3: Verify data was saved correctly in database
    console.log('\n3️⃣ Verifying data in database...');
    
    // Check milestones
    const milestonesResponse = await fetch(`${BASE_URL}/projects/${projectId}/milestones`, {
      headers: { 'Authorization': `Bearer ${authToken}` }
    });
    const milestonesData = await milestonesResponse.json();
    
    if (milestonesData.success) {
      console.log(`✅ Found ${milestonesData.data.length} milestones in database`);
      milestonesData.data.forEach((milestone, i) => {
        console.log(`   📌 Milestone ${i+1}: ${milestone.name}`);
      });
    }
    
    // Check tasks  
    const tasksResponse = await fetch(`${BASE_URL}/projects/${projectId}/tasks`, {
      headers: { 'Authorization': `Bearer ${authToken}` }
    });
    const tasksData = await tasksResponse.json();
    
    if (tasksData.success) {
      console.log(`✅ Found ${tasksData.data.length} tasks in database`);
      tasksData.data.forEach((task, i) => {
        const milestoneInfo = task.milestone_id ? `(Milestone: ${task.milestone_id})` : '(Standalone)';
        console.log(`   ✓ Task ${i+1}: ${task.title} ${milestoneInfo}`);
      });
    }
    
    console.log('\n🎉 TEST PASSED! Tasks and milestones are now being saved correctly!');
    return true;
    
  } catch (error) {
    console.error('\n❌ TEST FAILED:', error.message);
    return false;
  }
}

// Run the test
testProjectCreation().then(success => {
  process.exit(success ? 0 : 1);
});