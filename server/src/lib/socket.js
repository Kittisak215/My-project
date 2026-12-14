let io;

module.exports = {
  init: (httpServer) => {
    const { Server } = require('socket.io');
    const allowedOrigins = [
      'http://localhost:5173',
      process.env.FRONTEND_URL,
    ].filter(Boolean);

    io = new Server(httpServer, {
      cors: {
        origin: allowedOrigins,
        methods: ['GET', 'POST', 'PUT', 'PATCH', 'DELETE'],
        credentials: true,
      },
    });

    io.on('connection', (socket) => {
      console.log('Client connected to socket:', socket.id);
      socket.on('disconnect', () => {
        console.log('Client disconnected:', socket.id);
      });
    });

    return io;
  },
  getIO: () => {
    if (!io) {
      throw new Error('Socket.io not initialized!');
    }
    return io;
  },
};
