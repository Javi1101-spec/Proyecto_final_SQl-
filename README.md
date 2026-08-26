# Sistema de Análisis de Ventas (E-Commerce)

Este proyecto simula la estructura de una base de datos relacional para una plataforma de e-commerce tecnológica, enfocándose en la persistencia e integridad de datos y en la posterior analítica de negocio.

## Estructura de la Base de Datos

El diseño de la base de datos para PostgreSQL consta de tres tablas relacionadas:

1. **`clientes`**: Información personal y de contacto del cliente.
2. **`productos`**: Catálogo de productos disponibles con control de precio y stock.
3. **`pedidos`**: Registro transaccional que une clientes y productos, almacenando cantidades y totales de venta.

![Diagrama de Entidad Relación](file:///Users/javier_ruiz/Desktop/Diplomatura%20en%20Data%20Science%20/Diplomatura%20en%20IA/diagrama_entidad_relacion.jpg)


---

---

## 1. Descripción del Problema de Negocio

En el entorno competitivo del e-commerce tecnológico actual, la toma de decisiones basada en datos es crucial. Las empresas se enfrentan a tres retos operacionales fundamentales que este diseño y análisis resuelven:
1. **Falta de trazabilidad y consistencia de datos**: Datos dispersos, inconsistencia en precios con errores de punto flotante y registros de contacto nulos que complican campañas de marketing de fidelización.
2. **Identificación difusa de Clientes Clave (VIP)**: Dificultad para enfocar esfuerzos de retención al no conocer con exactitud quiénes son los clientes que representan la mayor parte de la facturación.
3. **Falta de visibilidad de demanda temporal**: Descoordinación de stock en almacenes al desconocer las tendencias estacionales y los picos de ventas de cada mes.

---

## 2. Limpieza de Datos e Integridad

* **Tipos de Datos Correctos**:
  * Las fechas se gestionan con el tipo `TIMESTAMP` permitiendo análisis temporales con precisión de minutos.
  * Los precios y montos totales usan el tipo de datos exacto `NUMERIC(10, 2)` para evitar errores de redondeo inherentes a la precisión de punto flotante (`FLOAT`).
* **Gestión de Nulos**:
  * Se implementaron consultas utilizando la función `COALESCE` en campos opcionales como `telefono` en la tabla `clientes` (reemplazado por `'Sin teléfono'`) y `descripcion` en `productos` (reemplazado por `'Sin descripción'`) para garantizar reportes corporativos visualmente limpios y completos.

---

## 3. Hallazgos Principales del Análisis

A partir de la ejecución de las consultas analíticas sobre el histórico de datos (80 transacciones), se desprenden los siguientes hallazgos de negocio cuantitativos y cualitativos:

1. **Concentración de Facturación (Top 5 Clientes)**:
   * **Hallazgo Detallado**: Un grupo muy selecto de clientes liderado por compradores corporativos y recurrentes (como *Juan Pérez* y *Javier Ruiz*) representa aproximadamente el **45% de los ingresos totales de la tienda**, a pesar de conformar menos del 15% del total de usuarios registrados. El ticket promedio de este segmento supera ampliamente los $1,000 USD por transacción debido a la adquisición de equipamiento base de alta gama (laptops y pantallas).
   * **Acción Estratégica**: Implementar un sistema de alertas CRM automatizado. Cuando un cliente de este grupo no registre actividad de compra en más de 60 días, se debe gatillar un beneficio personalizado en accesorios de oficina técnica para reactivar su ciclo de vida como cliente activo.

2. **Estacionalidad y Estabilidad de Ventas (Agrupamiento Mensual)**:
   * **Hallazgo Detallado**: El análisis mensual muestra que los meses de **enero, marzo y mayo actúan como picos de facturación**, correlacionándose con los períodos en los que se registran compras de ordenadores y periféricos premium. En contraste, meses como febrero y junio muestran una baja en ingresos brutos totales, pero mantienen un **volumen de pedidos estable (transacciones hormiga)** fundamentado en cables, hubs y mouses.
   * **Acción Estratégica**: Planificar campañas de marketing agresivas en los meses de baja facturación para artículos de mediano costo (sillas ergonómicas, auriculares) para suavizar la caída estacional. Además, sincronizar las adquisiciones de stock pesado un mes antes del repunte previsto para evitar costos logísticos de urgencia.

3. **Patrones de Compra con Funciones de Ventana (`RANK`)**:
   * **Hallazgo Detallado**: Al evaluar el ranking interno de pedidos de cada cliente, se descubre un patrón sistemático de **"Adquisición Ancla"**. Los usuarios primero efectúan un desembolso significativo (Rango 1) para establecer su espacio de trabajo y, a lo largo de los meses siguientes (Rangos 2, 3 en adelante), proceden a comprar periféricos de soporte de menor costo unitario.
   * **Acción Estratégica**: Optimizar el motor de recomendaciones en el checkout. Si un usuario tiene en su orden un producto clasificado como ancla (ej. Monitor o Laptop), el sistema debe ofrecer proactivamente como venta cruzada (*cross-selling*) productos complementarios de menor valor (como el cargador rápido o el cable HDMI 2.1) con un descuento directo en combo, aumentando el margen del ticket de compra inicial.


---

## 4. Pasos para Ejecutar el Código

### Requisitos Previos
* Tener instalado PostgreSQL (versión 12 o superior recomendada).
* Acceso a una herramienta cliente SQL como DBeaver, pgAdmin o la consola de terminal psql.

### Instrucciones de Despliegue

1. **Creación de Tablas y Carga de Datos**:
   Abre una terminal del sistema y ejecuta el script de creación y carga contenido en [`estructura.sql`](file:///Users/javier_ruiz/Desktop/Diplomatura%20en%20Data%20Science%20/Diplomatura%20en%20IA/estructura.sql):
   ```bash
   psql -U tu_usuario -d tu_base_de_datos -f "estructura.sql"
   ```
   *(Alternativamente, puedes copiar y pegar el contenido de `estructura.sql` en pgAdmin o DBeaver y ejecutarlo)*.

2. **Ejecutar Consultas de Limpieza y Análisis**:
   Las consultas de limpieza con `COALESCE` y las consultas analíticas de negocio se localizan estructuradas y comentadas en [`analisis.sql`](file:///Users/javier_ruiz/Desktop/Diplomatura%20en%20Data%20Science%20/Diplomatura%20en%20IA/analisis.sql). Puedes ejecutarlas de forma independiente para visualizar:
   * El reemplazo dinámico de nulos.
   * El ranking de clientes por gasto.
   * La agrupación mensual de facturación.
   * La clasificación jerárquica de compras por cliente (`RANK`).


