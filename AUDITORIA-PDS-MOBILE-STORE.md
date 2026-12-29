# Auditoría y conciliación del catálogo — Portela Digital Solutions

**Fecha de cotejo:** 29-12-2026  
**Fuente externa:** catálogo público de City Móvil en Kyte: https://citymovilcuba.kyte.site  
**Repositorio de trabajo:** `I1437731100/city-movil-regional`  
**Rama:** `feat/pds-availability-management`

## Criterio de catálogo

- Se conservan las 50 referencias históricas; no se elimina ningún producto por falta de disponibilidad o por no aparecer en Kyte.
- PDS no dispone actualmente de almacén físico. El catálogo representa disponibilidad comercial bajo pedido, no existencias físicas ni cantidades almacenadas.
- La marca PDS y la titularidad comercial permanecen en Portela Digital Solutions. City Móvil es una fuente/proveedor de referencia.
- Las cantidades mostradas por Kyte no se importan como cantidades PDS.
- Los precios del proveedor no se publican como precios de venta PDS.
- La disponibilidad se registra separadamente del estado de publicación y de la ficha del producto.

## Resultado del cotejo visible en Kyte

| Resultado | Cantidad | Tratamiento |
|---|---:|---|
| Productos que Kyte muestra disponibles | 34 | Marcados como disponibles bajo pedido, sujetos a confirmación antes de aceptar operación |
| Producto que Kyte muestra no disponible | 1 | BN46 conservado y marcado no disponible |
| Referencias no localizadas en la vista pública consultada | 15 | Conservadas y marcadas por confirmar |

Los 34 productos localizados incluyen 24 referencias de pantallas, 6 baterías, 1 cable Tipo C, 2 cargadores y 1 mica HD hidrogel. La batería BN46 aparece expresamente como no disponible. Las 15 referencias restantes (pegamentos, montaje, placas de carga y relojes) se mantienen en catálogo, con disponibilidad pendiente; ausencia en la página consultada no equivale a falta de existencia.

**Nota sobre pantallas:** la portada de Kyte anuncia 201 referencias en esa categoría. La vista pública indexada recuperada expone las 24 referencias que coinciden con las 24 pantallas históricas de PDS. No se inventan ni se agregan las restantes 177 sin fichas verificables.

## Campos de disponibilidad incorporados al catálogo de trabajo

- `availability_status`: `available`, `unavailable` o `pending`.
- `availability_source`: fuente del cotejo, cuando existe.
- `availability_checked_at`: fecha del cotejo.
- `availability_note`: interpretación operacional, sin convertir el inventario del proveedor en inventario propio.

El campo histórico `status` y las referencias originales se conservan sin sustitución.

## Sección solicitada en Gestión — especificación funcional

Nombre: **Disponibilidad comercial**.

Debe permitir filtrar por categoría y estado, buscar por nombre/modelo/SKU y cambiar únicamente el estado de disponibilidad del producto. No debe gestionar cantidades, entradas/salidas, ubicaciones, almacenes, compras ni movimientos de inventario.

Estados de operación:
1. **Disponible bajo pedido**: PDS puede gestionar una solicitud con el proveedor; no implica posesión física.
2. **No disponible**: no ofrecer como disponible.
3. **Por confirmar**: estado inicial o cuando la última verificación ya no sea fiable.

Cada cambio debe guardar usuario, fecha/hora, estado anterior, estado nuevo y fuente/nota. La disponibilidad se debe poder cambiar manualmente en Gestión, independientemente del cotejo inicial de Kyte.

## Integración técnica pendiente

El repositorio actual contiene un escaparate estático de un solo archivo HTML y no contiene el código fuente del módulo de gestión ni del Worker `pds-mobile-store-api`. Por seguridad, no se simula una administración persistente en el navegador ni se expone `ADMIN_API_KEY`.

La integración real requiere:
- migración D1 para los campos de disponibilidad;
- endpoint administrativo protegido por sesión/rol, nunca por una clave incrustada en el frontend;
- sección autenticada de Gestión que actualice solo disponibilidad;
- registro de auditoría;
- sincronización con el catálogo público sin mostrar cantidades ni datos internos.

La migración y el contrato de integración se entregan en esta rama para incorporarlos al código fuente del Worker cuando esté disponible. No se ejecuta ninguna escritura en producción ni se despliega esta rama.

