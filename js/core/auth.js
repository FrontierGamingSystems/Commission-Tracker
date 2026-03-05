// Auth guard - redirect to login if not authenticated
(function() {
  const session = getSession();
  if (!session) {
    window.location.href = 'index.html';
  }
})();
