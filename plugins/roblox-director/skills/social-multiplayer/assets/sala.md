# Ficha de sala
- Propósito, grupo objetivo, actividad sin acompañantes y sin chat.
- Ruta por actor, condiciones para invitar, reservas, caducidad, abandono, sustitución y reunión.
- Por transición documenta intención, emisor, guardas, ID, revisión, escritura, respuesta, feedback, foco y salida.
- Registra último hueco en disputa, invitación caducada y destino parcial. Adjunta trazas de origen y destino sin datos personales.
- Métrica por grupo y por jugador, coste de esperar, acceso individual y criterio de retirada.
- Modelo Session.luau para una sesión. Usa revisión creciente por decisión incluso en rechazo. En producción añade identidad de sesión, deduplicación en servidor, persistencia cuando corresponda y recuperación por instantánea.
