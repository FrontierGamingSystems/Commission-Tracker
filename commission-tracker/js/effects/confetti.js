// Canvas-based confetti animation
const Confetti = {
  canvas: null,
  ctx: null,
  particles: [],
  animId: null,

  init() {
    if (!this.canvas) {
      this.canvas = document.createElement('canvas');
      this.canvas.id = 'confetti-canvas';
      this.canvas.style.cssText = 'position:fixed;top:0;left:0;width:100%;height:100%;pointer-events:none;z-index:9999;display:none;';
      document.body.appendChild(this.canvas);
    }
    this.ctx = this.canvas.getContext('2d');
  },

  launch(colors = ['#f59e0b', '#ef4444', '#8b5cf6', '#3b82f6', '#10b981'], count = 80) {
    this.init();
    this.canvas.width = window.innerWidth;
    this.canvas.height = window.innerHeight;
    this.canvas.style.display = 'block';
    this.particles = [];

    for (let i = 0; i < count; i++) {
      this.particles.push({
        x: Math.random() * this.canvas.width,
        y: -20 - Math.random() * 100,
        w: 6 + Math.random() * 6,
        h: 4 + Math.random() * 4,
        color: colors[Math.floor(Math.random() * colors.length)],
        vx: (Math.random() - 0.5) * 4,
        vy: 2 + Math.random() * 4,
        rot: Math.random() * Math.PI * 2,
        rotSpeed: (Math.random() - 0.5) * 0.2,
        opacity: 1
      });
    }

    const animate = () => {
      this.ctx.clearRect(0, 0, this.canvas.width, this.canvas.height);
      let alive = false;

      this.particles.forEach(p => {
        p.x += p.vx;
        p.vy += 0.05;
        p.y += p.vy;
        p.rot += p.rotSpeed;
        p.vx *= 0.99;

        if (p.y > this.canvas.height - 50) {
          p.opacity -= 0.02;
        }

        if (p.opacity > 0 && p.y < this.canvas.height + 20) {
          alive = true;
          this.ctx.save();
          this.ctx.globalAlpha = p.opacity;
          this.ctx.translate(p.x, p.y);
          this.ctx.rotate(p.rot);
          this.ctx.fillStyle = p.color;
          this.ctx.fillRect(-p.w / 2, -p.h / 2, p.w, p.h);
          this.ctx.restore();
        }
      });

      if (alive) {
        this.animId = requestAnimationFrame(animate);
      } else {
        this.canvas.style.display = 'none';
        cancelAnimationFrame(this.animId);
      }
    };

    if (this.animId) cancelAnimationFrame(this.animId);
    animate();
  },

  gold() {
    this.launch(['#f59e0b', '#fbbf24', '#d97706', '#ffffff', '#fef3c7'], 120);
  },

  purple() {
    this.launch(['#8b5cf6', '#a78bfa', '#7c3aed', '#c4b5fd', '#ddd6fe'], 80);
  },

  blue() {
    this.launch(['#3b82f6', '#60a5fa', '#93c5fd', '#dbeafe', '#ffffff'], 60);
  }
};
