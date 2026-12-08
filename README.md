# NEXORA · Control de ventas (local)

Panel personal para registrar ventas y consultar las finanzas de NEXORA. No utiliza Supabase, cuentas externas, API keys ni servicios de base de datos.

## Empezar

1. Abre el repositorio y descarga el proyecto (Code > Download ZIP), o clónalo.
2. Abre `index.html` en un navegador moderno. Si tu navegador bloquea módulos locales, usa VS Code con Live Server; no requiere configuración de servicios.
3. La primera vez, crea una contraseña local de al menos 6 caracteres.
4. Registra tus ventas y gastos. Se guardan automáticamente en el almacenamiento local del navegador.

## Funciones

- Dashboard con ingresos, costo de productos vendidos, utilidad neta, cantidad de operaciones y desglose por categoría.
- Tres categorías: micas de cristal templado, fundas personalizadas y fundas de uso rudo.
- Registro, edición y eliminación de ventas.
- Precio de compra y venta por unidad, cantidad, fecha, gasto adicional asociado y notas.
- Registro separado de gastos operativos (envíos, empaques, traslados, etc.).
- Historial y búsqueda por categoría.
- Exportación de respaldo JSON.
- Diseño adaptable a escritorio y móvil.

## Cálculos

- Ingresos = cantidad × precio de venta unitario.
- Inversión en producto vendido = cantidad × costo de compra unitario.
- Ganancia de venta = ingresos − inversión del producto − gasto adicional asociado.
- Ganancia neta total = suma de ganancias de venta − otros gastos.

El costo de compra se contabiliza cuando registras la venta. Esta versión no lleva inventario de existencias.

## Dónde se guardan los datos

Los registros se almacenan en `localStorage` del navegador y dispositivo donde abras la aplicación. No se envían a un servidor.

**Importante:** los datos no se sincronizan entre dispositivos ni navegadores. Si borras los datos del sitio, cambias de navegador o dispositivo, o limpias el almacenamiento del navegador, puedes perderlos. Usa regularmente el botón **Exportar respaldo** y conserva el archivo JSON en un lugar seguro. La contraseña local es un bloqueo de acceso básico, no cifrado fuerte: no publiques información sensible esperando que esta versión funcione como un sistema bancario seguro.

## Publicar en Vercel manualmente

Puedes importar el repositorio en Vercel cuando quieras. No requiere variables de entorno ni base de datos. Usa Framework Preset **Other**, deja vacíos Build Command e Install Command y establece Output Directory en `.`.

Al publicarla, la aplicación sigue guardando los datos en el navegador de cada dispositivo. El dominio no crea una cuenta privada ni sincroniza registros. La protección de contraseña es local a cada navegador.
