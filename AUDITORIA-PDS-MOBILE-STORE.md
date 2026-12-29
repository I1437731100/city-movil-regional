# Auditoría y actualización — PDS Mobile Store

Fecha: 2026-12-29

## Decisión de continuidad
Se conserva el repositorio histórico `city-movil-regional` para no romper GitHub Pages ni perder historial. Se crea una rama de respaldo antes de actualizar `main`: `backup/pre-pds-mobile-store-20261229`.

## Hallazgos técnicos del proyecto anterior
- Sitio estático de un solo archivo HTML, sin backend, base de datos ni panel administrativo.
- Publicación mediante GitHub Actions y GitHub Pages; el workflow existente despliega el contenido de la raíz en cada push a `main`.
- Catálogo embebido en JavaScript: 50 referencias en nueve familias.
- Búsqueda y filtros por categoría; solicitud se arma en el navegador.
- No existían imágenes/fichas técnicas completas, administración de productos, sincronización, cuentas, inventario propio ni registro de pedidos en servidor.
- El carrito y sus datos eran solo una ayuda temporal del navegador; no había flujo transaccional.
- Los precios se calculaban con parámetros fijos `RATE=970`, `ADD_CUP=1250`, `ADD_USD=1.30`. Se retiran del escaparate porque no están aprobados como política comercial permanente.
- La interfaz anterior mostraba cantidades del proveedor como “referencia de origen”; se retira su presentación pública para evitar confundirlas con inventario PDS.
- El texto anterior limitaba la identidad a Cienfuegos/Santa Clara y presentaba City Móvil en el relato comercial. Se sustituye por PDS Mobile Store como unidad propia y cobertura a confirmar por operación.

## Conciliación del catálogo
- Se preservan todas las 50 referencias anteriores, con IDs de migración PDS-001 a PDS-050 y sus slugs históricos.
- Las categorías se mantienen: Pantallas, Baterías, Cables, Cargadores, Micas, Pegamentos, Montaje, Placas de carga y Relojes.
- El catálogo público Kyte anuncia 201 referencias de pantallas; la vista recuperada expone 24. No se inventan las 177 restantes. Quedan pendientes de extracción y conciliación individual.
- El resto de categorías coincide con el registro anterior, con una observación: BN46 aparece como no disponible en Kyte. Se conserva, marcada para cotizar/confirmar.
- Los números de disponibilidad en Kyte no se convierten en stock PDS.
- Los precios del proveedor no se publican como precios de venta PDS.

## Cambios aplicados al escaparate
- Identidad y título PDS Mobile Store.
- Diseño adaptable a móvil y escritorio, con paleta PDS tecnológica.
- Búsqueda, filtros y selección de varias referencias.
- Solicitud de cotización copiable; sin pago automático ni reserva falsa.
- Avisos claros sobre disponibilidad, precio, plazo y garantía sujetos a confirmación.
- Eliminación de márgenes y tasas fijas no validadas.

## Próximas fases técnicas
1. Completar las 177 pantallas faltantes con datos verificables de Kyte.
2. Enriquecer fichas con compatibilidad, calidad, fotos autorizadas y garantía confirmada.
3. Crear backend y panel privado para catálogo, clientes, proveedores, pedidos, anticipos, gastos y margen por operación.
4. Añadir almacenamiento local robusto y sincronización; no exponer costos de proveedor ni datos de clientes en el frontend público.
5. Activar canales de contacto únicamente cuando PDS confirme los datos oficiales.

## Fuentes
- Catálogo de referencia: https://citymovilcuba.kyte.site
- Repositorio histórico: https://github.com/I1437731100/city-movil-regional
