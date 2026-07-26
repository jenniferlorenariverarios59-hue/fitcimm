<!DOCTYPE html>

<html class="light" lang="es"><head>
    <meta charset="utf-8"/>
    <meta content="width=device-width, initial-scale=1.0" name="viewport"/>
    <title>PartnerPortal - Registro de Nuevo Socio</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com" rel="preconnect"/>
    <link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
    <link href="https://fonts.googleapis.com/css2?family=Hanken+Grotesk:wght@600;700&amp;family=Inter:wght@400;500;600&amp;display=swap" rel="stylesheet"/>
    <!-- Material Symbols -->
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    "colors": {
                        "inverse-primary": "#b2c5ff",
                        "secondary-container": "#dee0e2",
                        "tertiary-fixed": "#d7e2ff",
                        "surface-tint": "#0c56d0",
                        "surface-container-lowest": "#ffffff",
                        "tertiary-fixed-dim": "#b4c7f1",
                        "on-tertiary": "#ffffff",
                        "surface-container-low": "#f0f3ff",
                        "on-error-container": "#93000a",
                        "on-secondary-container": "#606365",
                        "on-tertiary-fixed-variant": "#34476a",
                        "background": "#f9f9ff",
                        "on-tertiary-container": "#c0d3fe",
                        "tertiary": "#314367",
                        "surface-bright": "#f9f9ff",
                        "outline-variant": "#c3c6d6",
                        "error-container": "#ffdad6",
                        "on-secondary-fixed-variant": "#444749",
                        "on-error": "#ffffff",
                        "on-primary": "#ffffff",
                        "primary": "#003d9b",
                        "outline": "#737685",
                        "secondary": "#5c5f60",
                        "on-primary-fixed": "#001848",
                        "secondary-fixed": "#e1e2e4",
                        "surface-container-high": "#dfe8ff",
                        "inverse-on-surface": "#ecf0ff",
                        "on-surface": "#091c35",
                        "on-tertiary-fixed": "#041b3c",
                        "on-secondary-fixed": "#191c1e",
                        "surface-variant": "#d6e3ff",
                        "surface-dim": "#cadbfc",
                        "on-primary-fixed-variant": "#0040a2",
                        "on-surface-variant": "#434654",
                        "inverse-surface": "#20314b",
                        "on-background": "#091c35",
                        "surface-container-highest": "#d6e3ff",
                        "tertiary-container": "#485b80",
                        "error": "#ba1a1a",
                        "primary-fixed-dim": "#b2c5ff",
                        "on-secondary": "#ffffff",
                        "primary-fixed": "#dae2ff",
                        "on-primary-container": "#c4d2ff",
                        "surface-container": "#e7eeff",
                        "primary-container": "#0052cc",
                        "surface": "#f9f9ff",
                        "secondary-fixed-dim": "#c5c6c8"
                    },
                    "borderRadius": {
                        "DEFAULT": "0.125rem",
                        "lg": "0.25rem",
                        "xl": "0.5rem",
                        "full": "0.75rem"
                    },
                    "spacing": {
                        "max-width-form": "560px",
                        "margin-mobile": "16px",
                        "xxl": "48px",
                        "xs": "4px",
                        "sm": "8px",
                        "unit": "4px",
                        "xl": "32px",
                        "lg": "24px",
                        "margin-desktop": "auto",
                        "gutter": "24px",
                        "md": "16px"
                    },
                    "fontFamily": {
                        "headline-lg": ["Hanken Grotesk"],
                        "body-md": ["Inter"],
                        "body-lg": ["Inter"],
                        "headline-md": ["Hanken Grotesk"],
                        "label-md": ["Inter"],
                        "display-lg": ["Hanken Grotesk"],
                        "headline-lg-mobile": ["Hanken Grotesk"],
                        "label-sm": ["Inter"]
                    },
                    "fontSize": {
                        "headline-lg": ["32px", {"lineHeight": "40px", "letterSpacing": "-0.01em", "fontWeight": "600"}],
                        "body-md": ["16px", {"lineHeight": "24px", "fontWeight": "400"}],
                        "body-lg": ["18px", {"lineHeight": "28px", "fontWeight": "400"}],
                        "headline-md": ["24px", {"lineHeight": "32px", "fontWeight": "600"}],
                        "label-md": ["14px", {"lineHeight": "20px", "fontWeight": "600"}],
                        "display-lg": ["48px", {"lineHeight": "56px", "letterSpacing": "-0.02em", "fontWeight": "700"}],
                        "headline-lg-mobile": ["24px", {"lineHeight": "32px", "fontWeight": "600"}],
                        "label-sm": ["12px", {"lineHeight": "16px", "fontWeight": "500"}]
                    }
                },
            },
        }
    </script>
    <style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f4f5f7; /* Surface 0 as per Style Guidance */
        }
        .form-card {
            box-shadow: 0px 4px 20px rgba(0, 0, 0, 0.05);
        }
        .input-focus-ring:focus {
            outline: none;
            border-color: #0052CC;
            box-shadow: 0 0 0 2px rgba(0, 82, 204, 0.2);
        }
    </style>
</head>
<body class="flex flex-col min-h-screen text-on-surface">
<form action="RegistroSocios" method="post">
    <!-- TopNavBar -->
    <header class="bg-surface border-b border-outline-variant shadow-sm sticky top-0 z-50">
        <div class="flex justify-between items-center px-lg py-md max-w-7xl mx-auto w-full">
            <div class="text-headline-md font-headline-md font-bold text-primary">PartnerPortal</div>
            <nav class="hidden md:flex items-center gap-xl">
                <a class="text-primary font-bold border-b-2 border-primary pb-1 font-label-md text-label-md" href="#">Benefits</a>
                <a class="text-on-surface-variant hover:text-primary transition-colors duration-200 font-label-md text-label-md" href="#">Support</a>
            </nav>
            <div class="flex items-center gap-md">
                <button class="bg-primary hover:bg-[#002d72] text-on-primary px-lg py-sm rounded-lg transition-all active:scale-95 font-label-md text-label-md">
                    Login
                </button>
            </div>
        </div>
    </header>
    <!-- Main Content (Canvas) -->
    <main class="flex-grow flex items-center justify-center p-md md:p-xl">
        <div class="w-full max-w-max-width-form">
            <!-- Registration Flow Indicator (Progress Indicator) -->
            <div class="mb-xl px-xs">
                <div class="flex items-center justify-between mb-sm">
                    <span class="text-primary font-label-sm text-label-sm">Paso 1 de 1: Datos Personales</span>
                    <span class="text-secondary font-label-sm text-label-sm">100%</span>
                </div>
                <div class="w-full bg-secondary-container h-1 rounded-full overflow-hidden">
                    <div class="bg-primary h-full w-full"></div>
                </div>
            </div>
            <!-- Form Card -->
            <div class="form-card bg-surface-container-lowest border border-outline-variant rounded-xl p-xl">
                <header class="mb-xl">
                    <h1 class="font-headline-lg text-headline-lg text-on-surface mb-xs">Registro de Nuevo Socio</h1>
                    <p class="font-body-md text-body-md text-on-surface-variant">Complete el siguiente formulario para dar de alta a un nuevo socio en el portal institucional.</p>
                </header>
                <form class="space-y-lg" onsubmit="return false;">
                    <div class="grid grid-cols-1 gap-lg">
                        <!-- Documento -->
                        <div class="flex flex-col gap-xs">
                            <label class="font-label-md text-label-md text-on-surface" for="doc">Documento</label>
                            <input class="w-full h-12 px-md border border-outline-variant rounded-lg bg-white text-body-md input-focus-ring transition-all" name="documento" placeholder="Ej: 12.345.678-9" type="text"/>
                        </div>
                        <!-- Nombres & Apellidos -->
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-lg">
                            <div class="flex flex-col gap-xs">
                                <label class="font-label-md text-label-md text-on-surface" for="nombres">Nombres</label>
                                <input class="w-full h-12 px-md border border-outline-variant rounded-lg bg-white text-body-md input-focus-ring transition-all" name="nombres" placeholder="Ingresa nombres" type="text"/>
                            </div>
                            <div class="flex flex-col gap-xs">
                                <label class="font-label-md text-label-md text-on-surface" for="apellidos">Apellidos</label>
                                <input class="w-full h-12 px-md border border-outline-variant rounded-lg bg-white text-body-md input-focus-ring transition-all" name="apellidos" placeholder="Ingresa apellidos" type="text"/>
                            </div>
                        </div>
                        <!-- Teléfono -->
                        <div class="flex flex-col gap-xs">
                            <label class="font-label-md text-label-md text-on-surface" for="telefono">Teléfono</label>
                            <div class="relative">
                                <span class="absolute left-md top-1/2 -translate-y-1/2 material-symbols-outlined text-outline text-[20px]">call</span>
                                <input class="w-full h-12 pl-xl pr-md border border-outline-variant rounded-lg bg-white text-body-md input-focus-ring transition-all" name="telefono" placeholder="+54 9 11 0000-0000" type="tel"/>
                            </div>
                        </div>
                        <!-- Correo Electrónico -->
                        <div class="flex flex-col gap-xs">
                            <label class="font-label-md text-label-md text-on-surface" for="email">Correo Electrónico</label>
                            <div class="relative">
                                <span class="absolute left-md top-1/2 -translate-y-1/2 material-symbols-outlined text-outline text-[20px]">mail</span>
                                <input class="w-full h-12 pl-xl pr-md border border-outline-variant rounded-lg bg-white text-body-md input-focus-ring transition-all" name="email" placeholder="nombre@ejemplo.com" type="email"/>
                            </div>
                        </div>
                        <!-- Fecha de Nacimiento -->
                        <div class="flex flex-col gap-xs">
                            <label class="font-label-md text-label-md text-on-surface" for="dob">Fecha de Nacimiento</label>
                            <input class="w-full h-12 px-md border border-outline-variant rounded-lg bg-white text-body-md input-focus-ring transition-all" name="FechaNacimiento" type="date"/>
                        </div>
                    </div>
                    <div class="pt-lg">
                        <button class="w-full h-[48px] bg-primary hover:bg-[#002d72] text-on-primary font-label-md text-label-md rounded-lg shadow-sm transition-all transform active:scale-95 flex items-center justify-center gap-sm" type="submit">
                            Registrar Socio
                            <span class="material-symbols-outlined text-[18px]">person_add</span>
                        </button>
                    </div>
                    <p class="text-center font-label-sm text-label-sm text-secondary pt-md">
                        Al registrarte, confirmas que los datos ingresados son verídicos y están sujetos a validación institucional.
                    </p>
                </form>
            </div>
            <!-- Side Visual/Illustration Area (Decorative pattern) -->
            <div class="mt-xl grid grid-cols-3 gap-md opacity-20 hidden md:grid">
                <div class="h-1 bg-primary rounded-full"></div>
                <div class="h-1 bg-outline rounded-full"></div>
                <div class="h-1 bg-outline-variant rounded-full"></div>
            </div>
        </div>
    </main>
    <!-- Footer -->
    <footer class="bg-surface-container-lowest border-t border-outline-variant">
        <div class="flex flex-col md:flex-row justify-between items-center px-lg py-xl max-w-7xl mx-auto w-full gap-md">
            <div class="font-label-sm text-label-sm text-secondary">
                © 2024 PartnerPortal. All rights reserved.
            </div>
            <div class="flex gap-lg items-center">
                <a class="font-label-sm text-label-sm text-secondary hover:underline hover:text-primary transition-all" href="#">Términos de Servicio</a>
                <a class="font-label-sm text-label-sm text-secondary hover:underline hover:text-primary transition-all" href="#">Política de Privacidad</a>
                <a class="font-label-sm text-label-sm text-secondary hover:underline hover:text-primary transition-all" href="#">Contact Info</a>
            </div>
        </div>
    </footer>
    <!-- Micro-interaction for form validation visual feedback -->
    <script>
        document.querySelectorAll('input').forEach(input => {
            input.addEventListener('blur', function() {
                if(this.value === "" && this.hasAttribute('required')) {
                    this.classList.add('border-error');
                    this.classList.remove('border-outline-variant');
                } else {
                    this.classList.remove('border-error');
                    this.classList.add('border-outline-variant');
                }
            });
        });
    </script>
</form>
</body></html>