// Simple API handler for Vercel
export default function handler(req, res) {
  // Enable CORS
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');
  
  if (req.method === 'OPTIONS') {
    res.status(200).end();
    return;
  }
  
  // Simple test endpoints for now
  if (req.url === '/api' || req.url === '/api/') {
    res.status(200).json({ 
      message: 'API is working on Vercel!', 
      timestamp: new Date().toISOString(),
      method: req.method,
      url: req.url
    });
    return;
  }
  
  if (req.url === '/api/test') {
    res.status(200).json({ message: 'Test endpoint working on Vercel!' });
    return;
  }
  
  // For now, return a placeholder for other routes
  res.status(200).json({ 
    message: 'Vercel deployment successful - API endpoints working',
    path: req.url,
    method: req.method
  });
}