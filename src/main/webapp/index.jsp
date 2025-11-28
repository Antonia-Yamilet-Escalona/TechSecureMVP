<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>TECHSECURE - Cotizador</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f6f9; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        
        /* Estilos del Catálogo (Izquierda) */
        .product-card { cursor: pointer; transition: 0.2s; border: 1px solid #e0e0e0; background: white; }
        .product-card:hover { transform: translateY(-3px); border-color: #198754; box-shadow: 0 5px 15px rgba(25, 135, 84, 0.2); }
        .product-card:active { transform: scale(0.98); }
        
        /* --- NUEVO ESTILO DEL BOTÓN DE AGREGAR (+) --- */
        .btn-add { 
            width: 40px; height: 40px; /* Un poco más grande */
            border-radius: 50% !important; /* Perfectamente redondo */
            padding: 0; 
            display: flex; align-items: center; justify-content: center; 
            font-weight: bold; font-size: 1.4rem; transition: 0.3s;
            border: 2px solid #198754; /* Borde verde inicial */
            color: #198754; /* Color del más verde inicial */
            background: transparent;
        }
        
        /* Efecto al pasar el mouse (Hover) - Se pone verde sólido */
        .btn-add:hover, .product-card:hover .btn-add { 
            background-color: #198754 !important; 
            color: white !important; 
            transform: rotate(90deg); /* Un pequeño giro coqueto al seleccionar */
        }

        .emoji-icon { font-size: 2.5rem; margin-bottom: 10px; }
        
        /* Estilos de la Cotización (Derecha) */
        .invoice-box { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.05); border-top: 5px solid #0d6efd; }
        .brand-header { color: #0d6efd; font-weight: 800; letter-spacing: 1px; }
        
        /* OCULTAR COSAS AL IMPRIMIR */
        @media print {
            body { background: white; }
            .no-imprimir { display: none !important; }
            .invoice-box { box-shadow: none; border: none; width: 100%; position: absolute; top: 0; left: 0; }
            .col-md-5 { width: 100% !important; flex: 0 0 100%; max-width: 100%; }
            .input-cliente { display: none; }
            .texto-cliente-fijo { display: block !important; }
        }
        .texto-cliente-fijo { display: none; font-size: 1.2rem; font-weight: bold; color: #333; border-bottom: 1px solid #ccc; padding-bottom: 5px; }
    </style>
</head>
<body>

<nav class="navbar navbar-dark bg-primary mb-4 no-imprimir">
    <div class="container">
        <span class="navbar-brand mb-0 h1 fw-bold">🛡️ TECHSECURE | Sistema de Ventas</span>
    </div>
</nav>

<div class="container">
    <div class="row">
        
        <div class="col-md-7 no-imprimir">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h4 class="text-secondary">📦 Catálogo de Productos</h4>
                <span class="badge bg-success">Top Sellers Syscom</span>
            </div>
            
            <input type="text" id="buscador" class="form-control form-control-lg mb-4 shadow-sm" placeholder="🔍 Buscar equipo..." onkeyup="filtrarProductos()">

            <div class="row g-3" id="catalogo">
                </div>
        </div>

        <div class="col-md-5">
            <div class="invoice-box" id="hojaCotizacion">
                
                <div class="text-center mb-4 pb-3 border-bottom">
                    <h2 class="brand-header">TECHSECURE</h2>
                    <p class="text-muted small mb-1">Soluciones Tecnológicas y Seguridad</p>
                    <p class="small mb-0"><strong>RFC:</strong> TEKS-900101-MVP | <strong>Folio:</strong> <span id="folio">001</span></p>
                    <p class="small"><strong>Fecha:</strong> <span id="fechaHoy"></span></p>
                </div>
                
                <div class="mb-4">
                    <label class="form-label text-muted small">CLIENTE / EMPRESA:</label>
                    <input type="text" id="inputNombre" class="form-control input-cliente" placeholder="Escribe el nombre del cliente aquí..." oninput="actualizarNombreFijo()">
                    <div id="nombreFijo" class="texto-cliente-fijo">Público en General</div>
                </div>

                <table class="table table-hover">
                    <thead class="table-light">
                        <tr>
                            <th>Descripción</th>
                            <th class="text-end">Importe</th>
                            <th class="text-end no-imprimir" style="width: 30px;"></th>
                        </tr>
                    </thead>
                    <tbody id="listaCotizacion">
                        <tr><td colspan="3" class="text-center text-muted py-4"><i>Selecciona productos del catálogo para agregar</i></td></tr>
                    </tbody>
                </table>

                <div class="mt-4 pt-3 border-top">
                    <div class="d-flex justify-content-between mb-1">
                        <span class="text-muted">Subtotal:</span>
                        <span id="subtotal" class="fw-bold">$0.00</span>
                    </div>
                    <div class="d-flex justify-content-between mb-1">
                        <span class="text-muted">IVA (16%):</span>
                        <span id="iva">$0.00</span>
                    </div>
                    <div class="d-flex justify-content-between align-items-center mt-3 p-2 bg-light rounded">
                        <span class="h5 mb-0">TOTAL NETO:</span>
                        <span id="total" class="h4 mb-0 text-primary">$0.00</span>
                    </div>
                </div>
                
                <div class="mt-5 text-center small text-muted">
                    <p>Cotización válida por 15 días.<br>Gracias por su preferencia.</p>
                </div>

                <div class="mt-4 d-grid gap-2 no-imprimir">
                    <button onclick="window.print()" class="btn btn-success btn-lg shadow fw-bold">🖨️ GENERAR COTIZACIÓN PDF</button>
                    <button onclick="limpiar()" class="btn btn-outline-secondary">🗑️ Nueva Cotización</button>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    const productos = [
        { id: 1, nombre: "DVR 4 Canales TurboHD con SSD (DS-E04HGHI-B)", precio: 1450.00, img: "📼" },
        { id: 2, nombre: "Cámara Bala IP 4MP Dual Light (DS-2CD2043G2-LI2U)", precio: 2890.00, img: "📷" },
        { id: 3, nombre: "PTZ IP 2MP Zoom 25X Acusense (DS-2DE5225W-AE)", precio: 9800.00, img: "🔭" },
        { id: 4, nombre: "Torniquete Trípode Acero Inox (DS-K3G200LX-R)", precio: 18500.00, img: "🚧" },
        { id: 5, nombre: "Mini OTDR Fibra Monomodo (LP-M-OTDR)", precio: 4200.00, img: "📉" },
        { id: 6, nombre: "Router Huawei eKit 7 Puertos PoE (S380-S8P2T)", precio: 3100.00, img: "📶" },
        { id: 7, nombre: "Switch Huawei Gigabit PoE Capa 3 (S310-24P4X)", precio: 11500.00, img: "🖧" },
        { id: 8, nombre: "Altavoz de Techo TruAudio 6.5in (SP-6)", precio: 2100.00, img: "🔊" },
        { id: 9, nombre: "Barra de Sonido VSSL Dolby/Wifi (SXBAR)", precio: 14900.00, img: "🎶" },
        { id: 10, nombre: "Amplificador Mezclador Epcom 120W (SF-120DTB)", precio: 5400.00, img: "🎛️" },
        { id: 11, nombre: "Mano de Obra (Instalación)", precio: 1500.00, img: "🛠️" }
    ];

    let cotizacion = [];

    function cargarCatalogo() {
        const contenedor = document.getElementById("catalogo");
        contenedor.innerHTML = ""; 
        
        productos.forEach(prod => {
            contenedor.innerHTML += `
                <div class="col-md-6 producto-item">
                    <div class="card product-card p-2">
                        <div class="d-flex align-items-center justify-content-between">
                            <div class="d-flex align-items-center">
                                <div class="me-3 fs-2">${prod.img}</div>
                                <div>
                                    <h6 class="mb-0 small fw-bold text-dark" style="line-height: 1.2;">${prod.nombre}</h6>
                                    <small class="text-primary fw-bold">$${prod.precio.toFixed(2)}</small>
                                </div>
                            </div>
                            <button class="btn btn-add shadow-sm" onclick="agregar(${prod.id})">+</button>
                        </div>
                    </div>
                </div>
            `;
        });
    }

    function agregar(id) {
        const prod = productos.find(p => p.id === id);
        cotizacion.push(prod);
        renderizarTabla();
    }

    function eliminar(index) {
        cotizacion.splice(index, 1);
        renderizarTabla();
    }

    function renderizarTabla() {
        const lista = document.getElementById("listaCotizacion");
        
        if (cotizacion.length === 0) {
            lista.innerHTML = '<tr><td colspan="3" class="text-center text-muted py-4"><i>Selecciona productos del catálogo para agregar</i></td></tr>';
            actualizarTotales(0);
            return;
        }

        lista.innerHTML = "";
        let subtotal = 0;

        cotizacion.forEach((item, index) => {
            subtotal += item.precio;
            lista.innerHTML += `
                <tr>
                    <td><small>${item.nombre}</small></td>
                    <td class="text-end"><small>$${item.precio.toFixed(2)}</small></td>
                    <td class="text-end no-imprimir">
                        <button class="btn btn-sm text-danger p-0 fw-bold" onclick="eliminar(${index})">×</button>
                    </td>
                </tr>
            `;
        });
        actualizarTotales(subtotal);
    }

    function actualizarTotales(subtotal) {
        const iva = subtotal * 0.16;
        const total = subtotal + iva;

        document.getElementById("subtotal").innerText = "$" + subtotal.toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits: 2});
        document.getElementById("iva").innerText = "$" + iva.toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits: 2});
        document.getElementById("total").innerText = "$" + total.toLocaleString('en-US', {minimumFractionDigits: 2, maximumFractionDigits: 2});
    }

    function filtrarProductos() {
        const texto = document.getElementById("buscador").value.toLowerCase();
        const items = document.getElementsByClassName("producto-item");
        Array.from(items).forEach(item => {
            const contenido = item.innerText.toLowerCase();
            item.style.display = contenido.includes(texto) ? "block" : "none";
        });
    }

    function actualizarNombreFijo() {
        const nombre = document.getElementById("inputNombre").value;
        document.getElementById("nombreFijo").innerText = nombre || "Público en General";
    }

    function limpiar() {
        cotizacion = [];
        renderizarTabla();
        document.getElementById("inputNombre").value = "";
        actualizarNombreFijo();
    }

    window.onload = function() {
        document.getElementById("fechaHoy").innerText = new Date().toLocaleDateString();
        cargarCatalogo();
        actualizarNombreFijo();
    };
</script>

</body>
</html>