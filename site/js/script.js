document.getElementById('actionBtn').addEventListener('click', function() {
  const now = new Date();
  const message = `🎉 Contenedor funcionando correctamente. Hora actual: ${now.toLocaleTimeString()}`;
  document.getElementById('message').textContent = message;
});