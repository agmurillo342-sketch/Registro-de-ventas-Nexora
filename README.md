# NEXORA · Control de ventas

Panel privado para registrar las ventas de NEXORA, calcular costos y ganancias y consultar el rendimiento total y por categoría.

## Funciones

- Dashboard financiero: ingresos, inversión en producto, gastos adicionales, utilidad neta y número de operaciones.
- Tres categorías independientes: micas de cristal templado, fundas personalizadas y fundas de uso rudo.
- Registro y edición de ventas con fecha, producto/modelo, cantidad, costo unitario, precio unitario, gastos asociados y notas.
- Cálculo automático de inversión, ingresos y ganancia por operación.
- Registro separado de gastos operativos (envíos, empaques, traslados, etc.).
- Historial por categoría y últimas ventas.
- Interfaz adaptable a móvil y escritorio.
- Autenticación por correo y contraseña y autorización exclusiva del usuario propietario mediante Supabase RLS.

## Fórmulas

- Ingresos = cantidad × precio de venta unitario.
- Inversión en producto = cantidad × costo de compra unitario.
- Ganancia de operación = ingresos − inversión en producto − gasto adicional asociado.
- Ganancia neta acumulada = ingresos − inversión en producto − gastos adicionales de ventas − otros gastos.

Los costos de compra se contabilizan como inversión cuando registras la venta. Este panel no es un inventario de existencias: registra las unidades vendidas y su costo asociado.

## Configuración requerida

### 1. Supabase

1. Crea un proyecto en [Supabase](https://supabase.com/).
2. En Authentication > Providers, deja habilitado Email.
3. Desactiva el registro público (Signups) en Authentication > Settings. Crea manualmente un solo usuario propietario desde Authentication > Users > Add user.
4. Copia el UUID de ese usuario.
5. Abre SQL Editor, pega el contenido de `schema.sql`, reemplaza `UUID_DEL_PROPIETARIO` por el UUID real y ejecuta el script.
6. En Project Settings > API copia Project URL y la clave publishable (o anon heredada).

### 2. Configuración local

Edita `config.js` y sustituye:
- `https://TU-PROYECTO.supabase.co` por tu Project URL.
- `TU_CLAVE_PUBLISHABLE_O_ANON` por tu clave publishable/anon.

No pongas nunca la clave `service_role` en el navegador ni en GitHub.

Abre el proyecto con un servidor estático local (por ejemplo, Live Server en VS Code). No abras `index.html` directamente con `file://`, porque los módulos ES y la autenticación requieren un servidor HTTP.

### 3. Vercel

Importa este repositorio en Vercel como proyecto estático:
- Framework Preset: Other
- Build Command: vacío
- Output Directory: `.`
- Install Command: vacío

Antes de publicar, configura Supabase y carga `config.js` con los valores del proyecto. Después de desplegar, añade el dominio de Vercel en Authentication > URL Configuration > Site URL y Redirect URLs.

## Privacidad

El acceso está protegido por Supabase Auth. Además, las tablas `sales` y `expenses` usan Row Level Security y solo permiten operaciones al UUID registrado en `owner_access`. Desactivar el registro público evita que terceros creen cuentas. No compartas tu contraseña ni el acceso al proyecto de Supabase.

## Stack

HTML, CSS, JavaScript (ES modules), Supabase Auth y PostgreSQL con RLS.
