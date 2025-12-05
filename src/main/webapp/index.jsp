<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>TECHSECURE | Sistema de Cotización</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        :root {
            --primary-color: #0d6efd;
            --secondary-color: #6c757d;
            --success-color: #198754;
            --bg-light: #f8f9fa;
        }

        body { background-color: var(--bg-light); font-family: 'Segoe UI', system-ui, sans-serif; }

        /* --- ESTILOS DEL CATÁLOGO (Lado Izquierdo) --- */
        .catalog-header {
            background: white; padding: 15px; border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05); margin-bottom: 20px;
        }

        .product-card {
            border: none; border-radius: 12px; background: white;
            transition: all 0.3s ease; position: relative; overflow: hidden;
            box-shadow: 0 2px 5px rgba(0,0,0,0.02); height: 100%;
        }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }

        .product-icon { font-size: 3rem; margin-bottom: 10px; display: block; }

        /* El Botón Verde Redondo (+) */
        .btn-add-circle {
            width: 45px; height: 45px; border-radius: 50%;
            background-color: white; border: 2px solid var(--success-color);
            color: var(--success-color); font-size: 1.5rem;
            display: flex; align-items: center; justify-content: center;
            position: absolute; bottom: 15px; right: 15px;
            cursor: pointer; transition: all 0.2s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .product-card:hover .btn-add-circle {
            background-color: var(--success-color); color: white;
            transform: scale(1.1) rotate(90deg);
        }

        /* --- ESTILOS DE LA FACTURA/COTIZACIÓN (Lado Derecho) --- */
        .invoice-container {
            background: white; padding: 30px; border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.08); position: sticky; top: 20px;
            border-top: 6px solid var(--primary-color);
        }

        .invoice-title { color: var(--primary-color); font-weight: 800; letter-spacing: -1px; }
        .invoice-watermark {
            position: absolute; top: 40%; left: 50%; transform: translate(-50%, -50%) rotate(-45deg);
            font-size: 4rem; color: rgba(0,0,0,0.03); font-weight: bold; pointer-events: none;
        }

        /* --- MODO IMPRESIÓN (Cuando le das Generar PDF) --- */
        @media print {
            @page { margin: 0; size: auto; }
            body { background: white; padding: 0; margin: 0; }
            
            /* Ocultar todo lo que no es la factura */
            .no-print, .navbar, .catalog-section, .btn-float-add { display: none !important; }
            
            /* Ajustar la factura para que ocupe toda la hoja */
            .col-md-5 { width: 100% !important; flex: 0 0 100%; max-width: 100%; }
            .invoice-container { 
                box-shadow: none; border: none; padding: 40px; 
                position: absolute; top: 0; left: 0; width: 100%;
            }
            
            /* Cambiar input por texto fijo */
            .input-cliente { display: none; }
            .print-client-name { display: block !important; font-size: 1.2rem; font-weight: bold; border-bottom: 1px solid #ddd; padding-bottom: 5px; }
        }

        .print-client-name { display: none; }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4 shadow-sm no-print">
        <div class="container">
            <a class="navbar-brand fw-bold" href="#">
                <i class="bi bi-shield-lock-fill"></i> TECHSECURE
            </a>
            <span class="text-white opacity-75">Sistema de Ventas v1.0 (MVP)</span>
        </div>
    </nav>

    <div class="container pb-5">
        <div class="row">
            
            <div class="col-md-7 catalog-section no-print">
                <div class="catalog-header d-flex justify-content-between align-items-center">
                    <div>
                        <h5 class="mb-0 fw-bold text-secondary">Catálogo de Productos</h5>
                        <small class="text-muted">Top Sellers Syscom & Hikvision</small>
                    </div>
                    <div class="input-group w-50">
                        <span class="input-group-text bg-white border-end-0"><i class="bi bi-search"></i></span>
                        <input type="text" id="buscador" class="form-control border-start-0 ps-0" placeholder="Buscar equipo..." onkeyup="filtrarProductos()">
                    </div>
                </div>

                <div class="row g-3" id="catalogo-grid">
                    </div>
            </div>

            <div class="col-md-5">
                <div class="invoice-container" id="hoja-impresion">
                    <div class="invoice-watermark">BORRADOR</div>
                    
                    <div class="d-flex justify-content-between align-items-start mb-4 border-bottom pb-3">
                        <div>
                            <h2 class="invoice-title m-0">TECHSECURE</h2>
                            <p class="text-muted small mb-0">Soluciones Tecnológicas y Seguridad</p>
                            <p class="text-muted small">RFC: TEKS-900101-MVP</p>
                        </div>
                        <div class="text-end">
                            <h5 class="fw-bold text-dark mb-1">COTIZACIÓN</h5>
                            <p class="mb-0 small"><strong>Folio:</strong> <span class="text-danger">A-001</span></p>
                            <p class="mb-0 small"><strong>Fecha:</strong> <span id="fecha-hoy"></span></p>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label text-uppercase text-muted small fw-bold mb-1">Cliente / Empresa:</label>
                        <input type="text" id="input-cliente" class="form-control bg-light input-cliente" placeholder="Escriba el nombre del cliente aquí..." oninput="sincronizarNombre()">
                        <div id="print-cliente" class="print-client-name">Público en General</div>
                    </div>

                    <div class="table-responsive mb-4">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th scope="col" style="width: 60%">Descripción</th>
                                    <th scope="col" class="text-end">Precio</th>
                                    <th scope="col" class="text-end no-print" style="width: 10%"></th>
                                </tr>
                            </thead>
                            <tbody id="tabla-items">
                                <tr>
                                    <td colspan="3" class="text-center text-muted py-4">
                                        <i class="bi bi-cart-x fs-1 d-block mb-2 opacity-25"></i>
                                        Seleccione productos del catálogo
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <div class="row justify-content-end">
                        <div class="col-8">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted">Subtotal:</span>
                                <span class="fw-bold" id="lbl-subtotal">$0.00</span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted">IVA (16%):</span>
                                <span class="fw-bold" id="lbl-iva">$0.00</span>
                            </div>
                            <div class="d-flex justify-content-between border-top pt-2 mt-2">
                                <span class="h5 fw-bold text-primary">TOTAL NETO:</span>
                                <span class="h4 fw-bold text-primary" id="lbl-total">$0.00</span>
                            </div>
                        </div>
                    </div>

                    <div class="mt-5 pt-3 border-top text-center">
                        <p class="small text-muted mb-1">Precios sujetos a cambio sin previo aviso. Vigencia de 15 días.</p>
                        <p class="small fw-bold text-primary">www.techsecure.com.mx</p>
                    </div>

                    <div class="d-grid gap-2 mt-4 no-print">
                        <button onclick="window.print()" class="btn btn-success btn-lg shadow-sm">
                            <i class="bi bi-printer-fill me-2"></i> GENERAR COTIZACIÓN PDF
                        </button>
                        <button onclick="limpiarTodo()" class="btn btn-outline-danger btn-sm">
                            <i class="bi bi-trash"></i> Borrar Todo
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // --- 1. BASE DE DATOS (CATÁLOGO) ---
        const productos = [
            { id: 1, nombre: "DVR 4 Canales TurboHD SSD", precio: 1450.00, img: "📼", cat: "cctv" },
            { id: 2, nombre: "Cámara Bala IP 4MP Dual Light", precio: 2890.00, img: "📷", cat: "cctv" },
            { id: 3, nombre: "PTZ IP 2MP Zoom 25X Acusense", precio: 9800.00, img: "🔭", cat: "cctv" },
            { id: 4, nombre: "Torniquete Trípode Acero Inox", precio: 18500.00, img: "🚧", cat: "access" },
            { id: 5, nombre: "Mini OTDR Fibra Monomodo", precio: 4200.00, img: "📉", cat: "redes" },
            { id: 6, nombre: "Router Huawei eKit 7 Puertos PoE", precio: 3100.00, img: "📶", cat: "redes" },
            { id: 7, nombre: "Switch Huawei Gigabit PoE Capa 3", precio: 11500.00, img: "🖧", cat: "redes" },
            { id: 8, nombre: "Altavoz de Techo TruAudio 6.5in", precio: 2100.00, img: "🔊", cat: "audio" },
            { id: 9, nombre: "Barra de Sonido VSSL Dolby/Wifi", precio: 14900.00, img: "🎶", cat: "audio" },
            { id: 10, nombre: "Mano de Obra (Instalación)", precio: 1500.00, img: "🛠️", cat: "serv" }
        ];

        let carrito = [];

        // --- 2. RENDERIZADO DEL CATÁLOGO ---
        function renderCatalogo() {
            const container = document.getElementById("catalogo-grid");
            container.innerHTML = "";

            productos.forEach(p => {
                container.innerHTML += `
                    <div class="col-md-6 col-lg-6 product-item">
                        <div class="card product-card p-3">
                            <div class="d-flex align-items-center">
                                <div class="product-icon me-3">${p.img}</div>
                                <div>
                                    <h6 class="mb-1 fw-bold text-dark small">${p.nombre}</h6>
                                    <span class="badge bg-light text-primary border border-primary-subtle">$${p.precio.toLocaleString('en-US', {minimumFractionDigits: 2})}</span>
                                </div>
                            </div>
                            <div class="btn-add-circle shadow-sm" onclick="agregarProducto(${p.id})">
                                <i class="bi bi-plus"></i>
                            </div>
                        </div>
                    </div>
                `;
            });
        }

        // --- 3. LÓGICA DE NEGOCIO (CARRITO) ---
        function agregarProducto(id) {
            const item = productos.find(p => p.id === id);
            carrito.push(item);
            actualizarInterfaz();
        }

        function eliminarProducto(index) {
            carrito.splice(index, 1);
            actualizarInterfaz();
        }

        function actualizarInterfaz() {
            const tbody = document.getElementById("tabla-items");
            
            if (carrito.length === 0) {
                tbody.innerHTML = `
                    <tr>
                        <td colspan="3" class="text-center text-muted py-4">
                            <i class="bi bi-cart-x fs-1 d-block mb-2 opacity-25"></i>
                            <small>Seleccione productos...</small>
                        </td>
                    </tr>`;
                actualizarTotales(0);
                return;
            }

            tbody.innerHTML = "";
            let subtotal = 0;

            carrito.forEach((item, index) => {
                subtotal += item.precio;
                tbody.innerHTML += `
                    <tr>
                        <td><small class="fw-bold text-secondary">${item.nombre}</small></td>
                        <td class="text-end"><small>$${item.precio.toLocaleString('en-US', {minimumFractionDigits: 2})}</small></td>
                        <td class="text-end no-print">
                            <button class="btn btn-link text-danger p-0 btn-sm" onclick="eliminarProducto(${index})">
                                <i class="bi bi-trash-fill"></i>
                            </button>
                        </td>
                    </tr>
                `;
            });

            actualizarTotales(subtotal);
        }

        function actualizarTotales(subtotal) {
            const iva = subtotal * 0.16;
            const total = subtotal + iva;

            document.getElementById("lbl-subtotal").innerText = formatoDinero(subtotal);
            document.getElementById("lbl-iva").innerText = formatoDinero(iva);
            document.getElementById("lbl-total").innerText = formatoDinero(total);
        }

        function formatoDinero(cantidad) {
            return "$" + cantidad.toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits: 2});
        }

        // --- 4. UTILIDADES ---
        function filtrarProductos() {
            const busqueda = document.getElementById("buscador").value.toLowerCase();
            const tarjetas = document.querySelectorAll(".product-item");

            tarjetas.forEach(card => {
                const texto = card.innerText.toLowerCase();
                card.style.display = texto.includes(busqueda) ? "block" : "none";
            });
        }

        function sincronizarNombre() {
            const nombre = document.getElementById("input-cliente").value;
            const destino = document.getElementById("print-cliente");
            destino.innerText = nombre.trim() === "" ? "Público en General" : nombre;
        }

        function limpiarTodo() {
            carrito = [];
            document.getElementById("input-cliente").value = "";
            sincronizarNombre();
            actualizarInterfaz();
        }

        // INICIALIZAR
        window.onload = function() {
            document.getElementById("fecha-hoy").innerText = new Date().toLocaleDateString();
            renderCatalogo();
        };
    </script>
</body>
</html>