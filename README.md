# 🛡️ TECHSECURE - Sistema de Cotización Web (MVP)

## 📄 Resumen Ejecutivo

### Descripción
TECHSECURE es una aplicación web diseñada para optimizar el proceso de ventas de equipos de seguridad electrónica y telecomunicaciones. Este módulo permite la generación rápida de cotizaciones formales mediante un catálogo local de productos.

### Problema Identificado
La organización sufría de pérdida de oportunidades de venta debido a la ineficiencia operativa. [cite_start]El proceso manual de búsqueda de precios (en listas de Excel) y el cálculo manual de IVA y totales generaba tiempos de espera prolongados para el cliente y errores aritméticos frecuentes[cite: 251, 252].

### Solución
Se desarrolló un Módulo Web de Cotización Rápida (MVP). [cite_start]Esta herramienta centraliza un catálogo curado con los productos más vendidos (Top Sellers de Syscom) y automatiza los cálculos, permitiendo generar una hoja de cotización en PDF lista para imprimir en segundos[cite: 254].

### Arquitectura
La solución sigue una arquitectura web clásica de tres capas desplegada en un entorno local:
* **Frontend:** HTML5, JSP y Bootstrap 5 para la interfaz de usuario.
* **Backend:** Apache Tomcat (Servidor de Aplicaciones) procesando lógica Java.
* [cite_start]**Datos:** Persistencia en memoria (Arreglos Java/JS) para esta fase MVP[cite: 66].

### Diagrama de Arquitectura: 
https://drive.google.com/file/d/1G0a-tzn7QtaWve1uTTONAcbchhvPk-dN/view?usp=sharing

## 📑 Tabla de Contenidos (ToC)
1. [Requerimientos del Sistema](#-requerimientos-del-sistema)
2. [Instalación y Despliegue](#-instalación-y-despliegue)
3. [Configuración](#-configuración)
4. [Manual de Uso](#-manual-de-uso)
5. [Guía de Contribución](#-guía-de-contribución)
6. [Roadmap](#-roadmap)
7. [Producto y Demostración](#-producto-y-demostración)

## 💻 Requerimientos del Sistema
Para ejecutar este proyecto, necesitas contar con el siguiente software instalado:

* Java Development Kit (JDK): Versión 11 o superior (Recomendado: Eclipse Temurin 11).
* Servidor Web: Apache Tomcat 9.0 o superior.
* Gestor de Dependencias: Apache Maven 3.6+.
* Navegador Web: Google Chrome, Microsoft Edge o Firefox (versiones recientes).
* IDE Recomendado: NetBeans 12+ o IntelliJ IDEA.

## 🚀 Instalación y Despliegue

**¿Cómo instalar el ambiente de desarrollo?**\
Para trabajar en el código fuente:

1. Abre tu terminal (Git Bash).
2. Clona el repositorio:<br><br>
**Bash**
```
git clone https://github.com/Antonia-Yamilet-Escalona/TechSecureMVP.git
```

4. Abre el proyecto en NetBeans o IntelliJ IDEA seleccionando la carpeta clonada.
5. Permite que Maven descargue las dependencias necesarias.

**¿Cómo ejecutar pruebas manualmente?**\
El proyecto cuenta con integración continua, pero puedes correr pruebas locales:<br><br>
**Bash**
```
mvn test
```
** Implementación (Ejecución Local)**\
Para levantar el servidor y usar la aplicación:

**Opción A (Desde NetBeans):**

1. Haz clic derecho en el proyecto.
2. Selecciona "Run" o "Ejecutar".
3. NetBeans desplegará el WAR en Tomcat automáticamente.

**Opción B (Línea de Comandos):**<br><br>
**Bash**
```
mvn tomcat7:run
```
Una vez iniciado, abre tu navegador en: http://localhost:8080/TechSecureMVP

## ⚙️ Configuración
Archivos de Configuración
* pom.xml: Contiene las dependencias de Maven y la configuración del plugin de Tomcat.
* src/main/webapp/index.jsp: Contiene la lógica del catálogo y la configuración de productos (Array JSON en el script).

**Configuración de Requerimientos**\
No se requiere configuración de base de datos externa para esta versión MVP, ya que los datos son volátiles y residen en la memoria de la aplicación.

## 📖 Manual de Uso
**Para el Usuario Final (Vendedor)**
1. Ingresar: Accede a la URL local del sistema.
2. Buscar: Utiliza la barra de búsqueda para filtrar productos por nombre (ej. "Cámara", "Router").
3. Cotizar: Haz clic en el botón "+" (Verde) de las tarjetas de producto para agregarlos a la lista derecha.
4. Personalizar: Ingresa el nombre del cliente en el campo de texto "Cliente / Empresa".
5. Imprimir: Haz clic en el botón verde "GENERAR COTIZACIÓN PDF". El sistema ocultará el catálogo y preparará la hoja limpia para guardar como PDF o imprimir.

**Para el Usuario Administrador (Developers)**
* Para modificar precios o productos, edite directamente el objeto const productos dentro del archivo index.jsp y vuelva a desplegar la aplicación.

## 🤝 Guía de Contribución
Para colaborar en el desarrollo de TECHSECURE, seguimos el flujo de trabajo Gitflow Simplificado. Sigue estos pasos estrictos:

1. Clonar el repositorio:<br><br>

**Bash**
```
git clone https://github.com/Antonia-Yamilet-Escalona/TechSecureMVP.git
```

2. Crear un nuevo branch: Nunca trabajes sobre main o develop directamente. Crea una rama para tu tarea:<br><br>

**Bash**
```
git checkout develop
git checkout -b feature/nombre-de-tu-mejora
```
3. Realizar cambios y Commit:<br><br>

**Bash**
```
git add .
git commit -m "Descripción clara del cambio"
```
4. Enviar el Pull Request:

* Sube tu rama: <br><br>
**Bash**
```
git push origin feature/nombre-de-tu-mejora
```
* Ve a GitHub y crea un Pull Request comparando tu rama contra develop.

5. Merge: Espera la aprobación del administrador y realiza el Merge hacia develop.

## 🗺️ Roadmap (Futuro)
Los siguientes requerimientos están planificados para la versión 2.0:

* [ ] Implementación de Base de Datos MySQL para persistencia de clientes.
* [ ] Módulo de Login y Roles (Administrador vs Vendedor).
* [ ] Conexión vía API para obtener precios de Syscom en tiempo real.
* [ ] Historial de cotizaciones guardadas.




