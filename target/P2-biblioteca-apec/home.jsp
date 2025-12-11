<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Biblioteca UNAPEC - Sistema de Gestion</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --unapec-blue: #0066B3;
            --unapec-gold: #F5A623;
            --unapec-dark: #003366;
            --unapec-light: #E6F2FF;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            overflow-x: hidden;
        }

        .navbar-custom {
            background: white;
            box-shadow: 0 2px 10px rgba(0,102,179,0.1);
            padding: 0.5rem 0;
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            transition: all 0.3s ease;
        }

        .navbar-custom.scrolled {
            padding: 0.25rem 0;
            box-shadow: 0 4px 20px rgba(0,102,179,0.2);
        }

        .navbar-brand {
            display: flex;
            align-items: center;
            gap: 1rem;
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--unapec-blue) !important;
        }

        .navbar-brand img {
            height: 50px;
            transition: transform 0.3s ease;
        }

        .navbar-brand:hover img {
            transform: scale(1.05);
        }

        .nav-link {
            color: var(--unapec-dark) !important;
            font-weight: 600;
            padding: 0.5rem 1rem !important;
            transition: all 0.3s ease;
            position: relative;
        }

        .nav-link::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 0;
            height: 3px;
            background: var(--unapec-blue);
            transition: width 0.3s ease;
        }

        .nav-link:hover::after,
        .nav-link.active::after {
            width: 80%;
        }

        .hero-section {
            background: linear-gradient(135deg, var(--unapec-blue) 0%, var(--unapec-dark) 100%);
            min-height: 100vh;
            position: relative;
            overflow: hidden;
            display: flex;
            align-items: center;
            padding-top: 80px;
        }

        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1440 320"><path fill="%23ffffff" fill-opacity="0.1" d="M0,96L48,112C96,128,192,160,288,186.7C384,213,480,235,576,213.3C672,192,768,128,864,128C960,128,1056,192,1152,197.3C1248,203,1344,149,1392,122.7L1440,96L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z"></path></svg>') bottom center no-repeat;
            background-size: cover;
        }

        .hero-content {
            position: relative;
            z-index: 2;
            color: white;
        }

        .hero-title {
            font-size: 3.5rem;
            font-weight: 800;
            margin-bottom: 1.5rem;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
        }

        .hero-subtitle {
            font-size: 1.5rem;
            margin-bottom: 2rem;
            opacity: 0.95;
        }

        .about-section {
            padding: 5rem 0;
            background: white;
        }

        .about-section h2 {
            color: var(--unapec-blue);
            font-weight: 800;
            margin-bottom: 2rem;
            text-align: center;
            font-size: 2.5rem;
            position: relative;
            padding-bottom: 1rem;
        }

        .about-section h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 4px;
            background: var(--unapec-gold);
            border-radius: 2px;
        }

        .about-section p {
            font-size: 1.1rem;
            line-height: 1.8;
            color: #555;
            text-align: center;
            max-width: 900px;
            margin: 0 auto;
        }

        .login-section {
            padding: 5rem 0;
            background: var(--unapec-light);
        }

        .login-card {
            background: white;
            border-radius: 20px;
            padding: 3rem;
            box-shadow: 0 20px 60px rgba(0,102,179,0.2);
            max-width: 500px;
            margin: 0 auto;
        }

        .login-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .login-header i {
            font-size: 3rem;
            color: var(--unapec-blue);
            margin-bottom: 1rem;
        }

        .login-header h2 {
            color: var(--unapec-blue);
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .form-control {
            border-radius: 10px;
            border: 2px solid #e0e0e0;
            padding: 0.75rem 1rem;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: var(--unapec-blue);
            box-shadow: 0 0 0 0.2rem rgba(0,102,179,0.25);
        }

        .btn-login {
            background: linear-gradient(135deg, var(--unapec-blue) 0%, var(--unapec-dark) 100%);
            border: none;
            border-radius: 10px;
            padding: 0.75rem 2rem;
            font-weight: 600;
            color: white;
            width: 100%;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(0,102,179,0.4);
        }

        .features-section {
            padding: 5rem 0;
            background: white;
        }

        .features-section h2 {
            color: var(--unapec-blue);
            font-weight: 800;
            margin-bottom: 3rem;
            text-align: center;
            font-size: 2.5rem;
            position: relative;
            padding-bottom: 1rem;
        }

        .features-section h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 4px;
            background: var(--unapec-gold);
            border-radius: 2px;
        }

        .feature-card {
            text-align: center;
            padding: 2rem;
            border-radius: 15px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            height: 100%;
            border: 2px solid var(--unapec-light);
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 35px rgba(0,102,179,0.2);
            border-color: var(--unapec-blue);
        }

        .feature-icon {
            font-size: 3rem;
            margin-bottom: 1.5rem;
            color: var(--unapec-blue);
        }

        .feature-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--unapec-blue);
            margin-bottom: 1rem;
        }

        .feature-description {
            color: #666;
            line-height: 1.6;
        }

        .stats-section {
            background: linear-gradient(135deg, var(--unapec-blue) 0%, var(--unapec-dark) 100%);
            color: white;
            padding: 4rem 0;
        }

        .stat-card {
            text-align: center;
            padding: 2rem;
        }

        .stat-number {
            font-size: 3rem;
            font-weight: 800;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            font-size: 1.2rem;
            opacity: 0.9;
        }

        footer {
            background: var(--unapec-dark);
            color: white;
            padding: 3rem 0 1rem 0;
        }

        .footer-credits {
            text-align: center;
            padding-top: 2rem;
            margin-top: 2rem;
            border-top: 1px solid rgba(255,255,255,0.2);
        }

        .footer-credits p {
            margin: 0.5rem 0;
            font-size: 1rem;
        }

        .footer-credits strong {
            color: var(--unapec-gold);
        }

        .alert-custom {
            border-radius: 10px;
            border: none;
        }

        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }

            .hero-subtitle {
                font-size: 1.2rem;
            }

            .login-card {
                padding: 2rem;
            }

            .navbar-brand img {
                height: 40px;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-custom" id="mainNav">
        <div class="container">
            <a class="navbar-brand" href="#inicio">
                <img src="${pageContext.request.contextPath}/assets/logo-unapec_color.png" alt="UNAPEC Logo">
                Biblioteca UNAPEC
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="#inicio">Inicio</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#quienes-somos">Quienes Somos</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#servicios">Servicios</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#login">Login</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <section class="hero-section" id="inicio">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-12 hero-content text-center">
                    <h1 class="hero-title">
                        <i class="fas fa-book-reader"></i>
                        Bienvenido a la Biblioteca UNAPEC
                    </h1>
                    <p class="hero-subtitle">
                        Sistema Integral de Gestion Bibliotecaria
                    </p>
                    <div class="d-flex justify-content-center gap-4 flex-wrap mb-4">
                        <div class="d-flex align-items-center gap-2">
                            <i class="fas fa-check-circle"></i>
                            <span>Gestion de Prestamos</span>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <i class="fas fa-check-circle"></i>
                            <span>Catalogo Digital</span>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <i class="fas fa-check-circle"></i>
                            <span>Reportes Avanzados</span>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <i class="fas fa-check-circle"></i>
                            <span>Acceso 24/7</span>
                        </div>
                    </div>
                    <a href="#login" class="btn btn-login" style="max-width: 300px; margin: 0 auto;">
                        <i class="fas fa-sign-in-alt"></i> Acceder al Sistema
                    </a>
                </div>
            </div>
        </div>
    </section>

    <section class="about-section" id="quienes-somos">
        <div class="container">
            <h2>Quienes Somos</h2>
            <p class="mb-4">
                La Biblioteca de la Universidad APEC es un centro de recursos de informacion academica que apoya
                la formacion integral de nuestra comunidad universitaria. Con mas de 50 años de trayectoria,
                nos hemos consolidado como un espacio moderno y dinamico que facilita el acceso al conocimiento.
            </p>
            <p class="mb-4">
                Nuestro sistema de gestion bibliotecaria permite a estudiantes, profesores y personal administrativo
                acceder de manera eficiente a nuestro extenso catalogo de recursos bibliograficos, gestionar
                prestamos y consultar informacion academica de forma rapida y segura.
            </p>
            <p>
                Contamos con un equipo de profesionales comprometidos con brindar un servicio de excelencia,
                promoviendo la investigacion, el aprendizaje continuo y el desarrollo academico de toda
                nuestra comunidad UNAPEC.
            </p>
        </div>
    </section>

    <section class="features-section" id="servicios">
        <div class="container">
            <h2>Nuestros Servicios</h2>

            <div class="row g-4">
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-books"></i>
                        </div>
                        <h3 class="feature-title">Catalogo Digital</h3>
                        <p class="feature-description">
                            Accede a todo nuestro catalogo de libros, revistas y recursos educativos de forma digital y organizada.
                        </p>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-hand-holding-heart"></i>
                        </div>
                        <h3 class="feature-title">Prestamos Faciles</h3>
                        <p class="feature-description">
                            Solicita prestamos de manera rapida y sencilla. Gestion automatizada de fechas de devolucion.
                        </p>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <h3 class="feature-title">Reportes Detallados</h3>
                        <p class="feature-description">
                            Genera reportes completos sobre prestamos, inventario y estadisticas de uso de la biblioteca.
                        </p>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <h3 class="feature-title">Gestion de Usuarios</h3>
                        <p class="feature-description">
                            Control de acceso por roles: estudiantes, maestros y bibliotecarios con permisos personalizados.
                        </p>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-search"></i>
                        </div>
                        <h3 class="feature-title">Busqueda Avanzada</h3>
                        <p class="feature-description">
                            Encuentra libros por titulo, autor, genero o ISBN con nuestro sistema de busqueda inteligente.
                        </p>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <h3 class="feature-title">Historial Completo</h3>
                        <p class="feature-description">
                            Consulta el historial de prestamos, fechas de devolucion y multas de forma transparente.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="stats-section">
        <div class="container">
            <div class="row">
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-number">
                            <i class="fas fa-book"></i> 5000+
                        </div>
                        <div class="stat-label">Libros Disponibles</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-number">
                            <i class="fas fa-users"></i> 1200+
                        </div>
                        <div class="stat-label">Usuarios Activos</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-number">
                            <i class="fas fa-exchange-alt"></i> 800+
                        </div>
                        <div class="stat-label">Prestamos Mensuales</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-number">
                            <i class="fas fa-clock"></i> 24/7
                        </div>
                        <div class="stat-label">Acceso al Sistema</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="login-section" id="login">
        <div class="container">
            <div class="login-card">
                <div class="login-header">
                    <i class="fas fa-user-circle"></i>
                    <h2>Iniciar Sesion</h2>
                    <p class="text-muted">Ingresa con tu cedula</p>
                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger alert-custom alert-dismissible fade show" role="alert">
                        <i class="fas fa-exclamation-circle"></i>
                        <%= request.getAttribute("error") %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="mb-4">
                        <label for="cedula" class="form-label">
                            <i class="fas fa-id-card"></i> Cedula
                        </label>
                        <input type="text"
                               class="form-control"
                               id="cedula"
                               name="cedula"
                               placeholder="000-0000000-0"
                               required
                               pattern="\d{3}-\d{7}-\d{1}">
                        <small class="text-muted">Formato: 000-0000000-0</small>
                    </div>

                    <div class="mb-4">
                        <label for="password" class="form-label">
                            <i class="fas fa-lock"></i> Contraseña
                        </label>
                        <input type="password"
                               class="form-control"
                               id="password"
                               name="password"
                               placeholder="Ingresa tu contraseña"
                               required>
                    </div>

                    <button type="submit" class="btn btn-login">
                        <i class="fas fa-sign-in-alt"></i> Ingresar al Sistema
                    </button>
                </form>

                <div class="mt-4 text-center">
                    <small class="text-muted">
                        <i class="fas fa-info-circle"></i>
                        ¿No tienes acceso? Contacta al bibliotecario
                    </small>
                </div>
            </div>
        </div>
    </section>

    <footer>
        <div class="container">
            <div class="row">
                <div class="col-md-12 text-center">
                    <img src="${pageContext.request.contextPath}/assets/logo-unapec_color.png" alt="UNAPEC Logo" style="height: 60px; margin-bottom: 1rem;">
                    <p class="mb-0">
                        <i class="fas fa-book-open"></i>
                        &copy; 2025 Biblioteca UNAPEC - Sistema de Gestion Bibliotecaria
                    </p>
                    <small>Desarrollado con tecnologia moderna para la comunidad academica</small>
                </div>
            </div>
            <div class="footer-credits">
                <p><strong>Proyecto Academico</strong></p>
                <p>Desarrollado por: <strong>Alan Roman</strong> y <strong>Jerlyn Rodriguez</strong></p>
                <p>Materia: <strong>ISO-715 - Ingenieria de Software Orientada a Objetos</strong></p>
                <p>Universidad APEC &copy; 2025</p>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        window.addEventListener('scroll', function() {
            const navbar = document.getElementById('mainNav');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        });

        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    const navbarHeight = document.querySelector('.navbar-custom').offsetHeight;
                    const targetPosition = target.offsetTop - navbarHeight;

                    window.scrollTo({
                        top: targetPosition,
                        behavior: 'smooth'
                    });

                    document.querySelectorAll('.nav-link').forEach(link => {
                        link.classList.remove('active');
                    });
                    this.classList.add('active');
                }
            });
        });

        const sections = document.querySelectorAll('section[id]');
        const navLinks = document.querySelectorAll('.nav-link');

        window.addEventListener('scroll', () => {
            let current = '';
            const navbarHeight = document.querySelector('.navbar-custom').offsetHeight;

            sections.forEach(section => {
                const sectionTop = section.offsetTop - navbarHeight - 100;
                const sectionHeight = section.clientHeight;
                if (window.scrollY >= sectionTop && window.scrollY < sectionTop + sectionHeight) {
                    current = section.getAttribute('id');
                }
            });

            navLinks.forEach(link => {
                link.classList.remove('active');
                if (link.getAttribute('href') === `#${current}`) {
                    link.classList.add('active');
                }
            });
        });
    </script>
</body>
</html>
