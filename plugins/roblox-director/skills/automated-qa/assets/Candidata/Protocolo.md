[Disposición de los 17 hallazgos en RC1](Candidata-RC1.md)

# Expediente de verificación para 1.0

La edición 0.43 consolida las referencias de trabajo. Los resultados históricos conservan su revisión original. El usuario elige si ejecutar, qué casos, en qué destino y con qué límites.

## Elegir alcance
Usar [cobertura por área](Cobertura.csv) para identificar el criterio específico y sus titulares. Para cambios entre disciplinas seleccionar [recorridos](Recorridos.csv) por recurso y consumidor. Consultar [hallazgos de la auditoría](Hallazgos.csv) para vincular el riesgo abierto con su decisión de cierre. El [inventario de specs](Specs-Luau.csv) recoge los archivos con sufijo .spec.luau. Otras pruebas y casos manuales viven en sus capítulos originales.

## Niveles de evidencia
La revisión documental requiere identificar guía, contrato y contradicción concreta. Un caso local de Python o Luau requiere un entorno compatible y datos sintéticos. La integración de motor requiere un lugar de pruebas identificado. Para afirmar compatibilidad por cliente o dispositivo se necesita evidencia de esa combinación. El resultado de una capa solo acredita su propio alcance.

## Orden sugerido cuando se autorice
Comenzar por el contrato documental y el inicio local en directorio temporal. Continuar con las operaciones puras de dominio y luego sus adaptadores de persistencia. Reservar pruebas de Studio, sesiones múltiples y dispositivos para los casos que dependen de ellos. Mantener publicación, producción, gastos y datos reales fuera de una autorización de prueba local. Si falla un requisito previo registrar bloqueado y continuar con casos independientes dentro del alcance.

## Estados y cierre
Preparado significa que se conoce el criterio. Bloqueado requiere motivo y dependencia. Ejecutado requiere entorno, revisión y observación. Asignar conforme, discrepancia o inconcluso según el resultado. Al cambiar el contrato marcar pendiente de revisión a sus consumidores. Un caso no aplicable necesita motivo, responsable e impacto. Un hallazgo P0 abierto impide declarar cubierto el recorrido afectado. Para una decisión de salida identificar explícitamente cobertura disponible, exclusiones, riesgos aceptados y responsable. La aprobación de distribución es independiente.

## Ocho capacidades
Recuperar el contexto de revisión del diario. Investigar la fuente del requisito y sus límites. Comparar una ruta normal y otra interrumpida. Elegir el caso mínimo que discrimina el fallo. Formular qué observación refutaría la aceptación. Coordinar productor y consumidor del dato. Vincular regresiones a incidencias reales. Avanzar con la siguiente preparación autorizada y conservar la ejecución pendiente.

## Ficha por ejecución futura
ID de caso y requisito ___ · revisión del plugin y juego ___ · cliente, lugar y dispositivo ___ · titular ___ · autorización y alcance ___ · datos sintéticos ___ · condición inicial ___ · acción ___ · esperado ___ · observado ___ · evidencia local sin secretos ___ · discrepancia e incidencia ___ · limpieza o recuperación ___ · decisión y revisión siguiente ___

## Caso automatizable de inicio local
[Inicio y reanudación](test_inicio.py) usa biblioteca estándar de Python y una carpeta temporal. Invoca la entrada pública de planificación y revisa que las fichas del manifiesto sigan presentes al retomar, incluida movilidad sin repetir la opción. Ejecutarlo sería una prueba local con escritura temporal y requiere solicitud expresa.
