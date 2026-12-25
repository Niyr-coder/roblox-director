# Plantilla de oferta

## Antes de habilitar
- SKU, versión, canal, ID, propietario, destinatario, objetivo, alternativas gratuitas y prueba de comprensión.
- Qué recibe, alcance, cantidad, duración, renovación, solapamiento, devolución según canal y asistencia.
- Fuente oficial consultada, fecha, elegibilidad, restricciones, precio dinámico, coste total y estado de indisponibilidad.

| Situación | Fuente de verdad | Respuesta esperada |
|---|---|---|
| Pase | Titularidad verificada | Habilitar derecho sin sumar unidades al reconectar |
| Producto | Recibo y perfil persistido | Una concesión por PurchaseId |
| Suscripción | Estado y periodo aplicable | Acceso vigente y entrega por ciclo según contrato |
| Transferencia | Recibo de transferencia y rol | Procesar cada rol una vez |
| Azar pagado | Política y probabilidades vigentes | Cerrar ruta afectada si falla la verificación |

## Prueba de integración en lugar privado
1. Utiliza dobles de prueba sin pagos. Verifica dos servidores, reordenación, desconexión antes y después de guardar, perfil bloqueado, producto retirado y recibo ajeno.
2. Para el modelo Luau, candidate significa transformación propuesta. duplicate supone un registro coincidente. Ninguno demuestra por sí mismo persistencia. Confirma solo con estado durable coherente. Aísla el escritor y evita efectos externos en la transformación.
3. Comprueba capacidad del historial, recuperación, migración y avisos. Si falla, oculta la oferta y mantén activo el procesamiento de compras pendientes.
4. Registra alcance, uso, ingreso atribuido, distribución, quejas, progresión gratuita, criterio de parada, evidencia y responsable. Identifica qué requiere Studio o datos de producción.
