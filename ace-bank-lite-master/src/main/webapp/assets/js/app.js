/* ============================================
   ACE BANK LITE — Interactive JavaScript
   ============================================ */

document.addEventListener('DOMContentLoaded', () => {

    // ---- Toast Notification System ----
    initToastSystem();

    // ---- Balance Counter Animation ----
    animateBalanceCounter();

    // ---- Sign-Up Form Validation ----
    initSignUpValidation();

    // ---- Scroll-triggered Animations ----
    initScrollAnimations();

    // ---- Particle Background (subtle) ----
    initParticleCanvas();

    // ---- Card Tilt Effect ----
    initCardTilt();

    // ---- Mobile Nav Toggle (future-proof) ----
    initMobileNav();
});


/* ============================================
   TOAST NOTIFICATIONS
   ============================================ */
function initToastSystem() {
    // Create container if not present
    if (!document.querySelector('.toast-container')) {
        const container = document.createElement('div');
        container.className = 'toast-container';
        document.body.appendChild(container);
    }

    // Check for server-side messages embedded as data attributes
    const msgEl = document.querySelector('[data-toast-msg]');
    if (msgEl) {
        showToast(
            msgEl.dataset.toastMsg,
            msgEl.dataset.toastType || 'info'
        );
    }
}

/**
 * Show a toast notification
 * @param {string} message
 * @param {'success'|'error'|'info'|'warning'} type
 * @param {number} duration in ms
 */
function showToast(message, type = 'info', duration = 4000) {
    const container = document.querySelector('.toast-container');
    if (!container) return;

    const icons = {
        success: '✓',
        error: '✕',
        info: 'ℹ',
        warning: '⚠'
    };

    const toast = document.createElement('div');
    toast.className = `toast toast-${type}`;
    toast.innerHTML = `<span>${icons[type] || ''}</span><span>${message}</span>`;

    toast.addEventListener('click', () => dismissToast(toast));
    container.appendChild(toast);

    setTimeout(() => dismissToast(toast), duration);
}

function dismissToast(toast) {
    if (!toast || toast.classList.contains('toast-exit')) return;
    toast.classList.add('toast-exit');
    toast.addEventListener('animationend', () => toast.remove());
}


/* ============================================
   BALANCE COUNTER ANIMATION
   ============================================ */
function animateBalanceCounter() {
    const balanceEl = document.getElementById('balance-counter');
    if (!balanceEl) return;

    const rawText = balanceEl.textContent.trim();
    const target = parseFloat(rawText.replace(/,/g, ''));
    if (isNaN(target)) return;

    const duration = 1500;
    const fps = 60;
    const totalFrames = Math.round(duration / (1000 / fps));
    let frame = 0;

    // Easing function — ease-out cubic
    const easeOut = t => 1 - Math.pow(1 - t, 3);

    const counter = setInterval(() => {
        frame++;
        const progress = easeOut(frame / totalFrames);
        const current = target * progress;

        balanceEl.textContent = formatCurrency(current);

        if (frame >= totalFrames) {
            clearInterval(counter);
            balanceEl.textContent = formatCurrency(target);
        }
    }, 1000 / fps);
}

function formatCurrency(num) {
    // Indian number formatting
    return num.toLocaleString('en-IN', {
        minimumFractionDigits: 2,
        maximumFractionDigits: 2
    });
}


/* ============================================
   SIGN-UP FORM VALIDATION
   ============================================ */
function initSignUpValidation() {
    const form = document.getElementById('signup-form');
    if (!form) return;

    const fields = {
        firstName: {
            el: document.getElementById('firstName'),
            group: document.getElementById('firstName-group'),
            validate: v => v.trim().length >= 2,
            msg: 'First name must be at least 2 characters'
        },
        lastName: {
            el: document.getElementById('lastName'),
            group: document.getElementById('lastName-group'),
            validate: v => v.trim().length >= 2,
            msg: 'Last name must be at least 2 characters'
        },
        aadharNumber: {
            el: document.getElementById('aadharNumber'),
            group: document.getElementById('aadhar-group'),
            validate: v => /^\d{12}$/.test(v.replace(/\s/g, '')),
            msg: 'Aadhar number must be exactly 12 digits'
        },
        email: {
            el: document.getElementById('email'),
            group: document.getElementById('email-group'),
            validate: v => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v),
            msg: 'Please enter a valid email address'
        },
        password: {
            el: document.getElementById('password'),
            group: document.getElementById('password-group'),
            validate: v => v.length >= 10,
            msg: 'Password must be at least 10 characters'
        }
    };

    // Real-time validation on blur
    Object.values(fields).forEach(field => {
        if (!field.el) return;
        field.el.addEventListener('blur', () => validateField(field));
        field.el.addEventListener('input', () => {
            // Remove error on typing
            clearFieldError(field);
        });
    });

    // Submit validation
    form.addEventListener('submit', (e) => {
        let isValid = true;

        Object.values(fields).forEach(field => {
            if (!validateField(field)) {
                isValid = false;
            }
        });

        if (!isValid) {
            e.preventDefault();
            showToast('Please fix the errors in the form', 'error');
        }
    });
}

function validateField(field) {
    if (!field.el) return true;
    const value = field.el.value;
    const isValid = field.validate(value);

    if (!isValid && value.length > 0) {
        showFieldError(field);
        return false;
    } else {
        clearFieldError(field);
        return value.length > 0 ? true : false;
    }
}

function showFieldError(field) {
    if (!field.group) return;
    field.el.style.borderColor = 'var(--danger-400)';
    field.el.style.boxShadow = '0 0 0 3px rgba(239,68,68,0.12)';

    // Add error message if not present
    let errMsg = field.group.querySelector('.field-error');
    if (!errMsg) {
        errMsg = document.createElement('span');
        errMsg.className = 'field-error';
        errMsg.style.cssText = `
            display: block;
            color: var(--danger-400);
            font-size: 0.78rem;
            margin-top: 6px;
            animation: fadeInUp 0.3s ease both;
        `;
        field.group.appendChild(errMsg);
    }
    errMsg.textContent = field.msg;
}

function clearFieldError(field) {
    if (!field.el) return;
    field.el.style.borderColor = '';
    field.el.style.boxShadow = '';
    if (field.group) {
        const errMsg = field.group.querySelector('.field-error');
        if (errMsg) errMsg.remove();
    }
}


/* ============================================
   SCROLL-TRIGGERED ANIMATIONS
   ============================================ */
function initScrollAnimations() {
    const animatedElements = document.querySelectorAll(
        '.card, .transactions-section, .hero-content, .hero-illustration'
    );

    if (!animatedElements.length) return;

    const observer = new IntersectionObserver(
        (entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('fade-in-up');
                    observer.unobserve(entry.target);
                }
            });
        },
        { threshold: 0.1, rootMargin: '0px 0px -40px 0px' }
    );

    animatedElements.forEach(el => observer.observe(el));
}


/* ============================================
   PARTICLE BACKGROUND CANVAS
   ============================================ */
function initParticleCanvas() {
    // Only on index (landing) page
    const heroSection = document.querySelector('.hero-section');
    if (!heroSection) return;

    const canvas = document.createElement('canvas');
    canvas.id = 'particle-canvas';
    canvas.style.cssText = `
        position: fixed;
        top: 0; left: 0;
        width: 100%; height: 100%;
        pointer-events: none;
        z-index: 0;
        opacity: 0.4;
    `;
    document.body.insertBefore(canvas, document.body.firstChild);

    const ctx = canvas.getContext('2d');
    let width, height, particles;
    const PARTICLE_COUNT = 45;

    function resize() {
        width = canvas.width = window.innerWidth;
        height = canvas.height = window.innerHeight;
    }

    function createParticles() {
        particles = [];
        for (let i = 0; i < PARTICLE_COUNT; i++) {
            particles.push({
                x: Math.random() * width,
                y: Math.random() * height,
                vx: (Math.random() - 0.5) * 0.3,
                vy: (Math.random() - 0.5) * 0.3,
                r: Math.random() * 2 + 0.5,
                opacity: Math.random() * 0.5 + 0.1
            });
        }
    }

    function draw() {
        ctx.clearRect(0, 0, width, height);

        particles.forEach(p => {
            p.x += p.vx;
            p.y += p.vy;

            // Wrap around
            if (p.x < 0) p.x = width;
            if (p.x > width) p.x = 0;
            if (p.y < 0) p.y = height;
            if (p.y > height) p.y = 0;

            ctx.beginPath();
            ctx.arc(p.x, p.y, p.r, 0, Math.PI * 2);
            ctx.fillStyle = `rgba(91, 125, 252, ${p.opacity})`;
            ctx.fill();
        });

        // Draw connections
        for (let i = 0; i < particles.length; i++) {
            for (let j = i + 1; j < particles.length; j++) {
                const dx = particles[i].x - particles[j].x;
                const dy = particles[i].y - particles[j].y;
                const dist = Math.sqrt(dx * dx + dy * dy);

                if (dist < 150) {
                    ctx.beginPath();
                    ctx.moveTo(particles[i].x, particles[i].y);
                    ctx.lineTo(particles[j].x, particles[j].y);
                    ctx.strokeStyle = `rgba(91, 125, 252, ${0.06 * (1 - dist / 150)})`;
                    ctx.lineWidth = 0.5;
                    ctx.stroke();
                }
            }
        }

        requestAnimationFrame(draw);
    }

    resize();
    createParticles();
    draw();

    window.addEventListener('resize', () => {
        resize();
        createParticles();
    });
}


/* ============================================
   CARD TILT EFFECT
   ============================================ */
function initCardTilt() {
    const cards = document.querySelectorAll('.card');
    if (!cards.length) return;

    cards.forEach(card => {
        card.addEventListener('mousemove', (e) => {
            const rect = card.getBoundingClientRect();
            const x = e.clientX - rect.left;
            const y = e.clientY - rect.top;
            const centerX = rect.width / 2;
            const centerY = rect.height / 2;

            const rotateX = ((y - centerY) / centerY) * -4;
            const rotateY = ((x - centerX) / centerX) * 4;

            card.style.transform = `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) translateY(-3px)`;
        });

        card.addEventListener('mouseleave', () => {
            card.style.transform = '';
        });
    });
}


/* ============================================
   MOBILE NAV (future-proof)
   ============================================ */
function initMobileNav() {
    // Placeholder for hamburger menu toggle
    const hamburger = document.querySelector('.hamburger-btn');
    if (!hamburger) return;

    const navMenu = document.querySelector('header nav');
    if (!navMenu) return;

    hamburger.addEventListener('click', () => {
        navMenu.classList.toggle('open');
        hamburger.classList.toggle('active');
    });
}


/* ============================================
   CSV DOWNLOAD (Dashboard)
   ============================================ */
function downloadCSV() {
    const table = document.querySelector('.transactions-section table');
    if (!table) return;

    const rows = table.querySelectorAll('tr');
    let csv = [];

    rows.forEach(row => {
        const cols = row.querySelectorAll('th, td');
        const rowData = [];
        cols.forEach(col => {
            rowData.push('"' + col.textContent.trim().replace(/"/g, '""') + '"');
        });
        csv.push(rowData.join(','));
    });

    const blob = new Blob([csv.join('\n')], { type: 'text/csv;charset=utf-8;' });
    const link = document.createElement('a');
    link.href = URL.createObjectURL(blob);
    link.download = `acebank_transactions_${new Date().toISOString().slice(0,10)}.csv`;
    link.click();
    URL.revokeObjectURL(link.href);

    showToast('Transactions downloaded successfully!', 'success');
}
