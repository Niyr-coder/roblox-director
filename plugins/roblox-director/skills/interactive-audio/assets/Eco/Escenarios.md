# Plan pendiente · Eco
No ejecutar por defecto. Music.spec.luau y Access.spec.luau son archivos Luau independientes pensados para Lune con require relativo. Cubren solo Policy. La tabla es para una futura sesión autorizada de integración.

Situación | Acción prevista | Resultado esperado
---|---|---
Sin archivos | Activar baliza | Texto y estado siguen disponibles
Audio solo de ambiente | Activar | Baja música y aparece instrucción
Campana lista a los dos segundos | Esperar | No se reproduce ataque atrasado
Campana lista al segundo | Mantener señal | Una sola reproducción
Dos clientes | Activar casi a la vez | Una época compartida
Entrada tardía al segundo ocho | Entrar en zona | Quedan unos cuatro segundos de texto sin campana
Sin visibilidad del origen | Interactuar tras una pared | El servidor conserva el estado previo
Música silenciada | Activar y esperar cierre | Ganancia permanece en cero
Cambio de volumen | Editar Music durante alarma | Se recupera el nuevo valor
Sin baliza local | Recibir Signal | Texto disponible sin emisor
Cambio de cámara | Sustituir cámara activa | Un listener válido sin duplicar señal
Reaparición | Morir durante alarma | Una sola pantalla y misma época
Idioma | Pasar de es-MX a en-US durante alerta | Cambia texto y prompt sin repetir audio
Idioma no cubierto | Usar ja-JP | Respaldo inglés
Preferencia opaca | Reducir transparencia a cero | Panel opaco
Texto grande | Usar pantalla vertical estrecha | Texto accesible, registrar si requiere desplazamiento
Mando | Activar con prompt | Una activación y retorno a movimiento
Sin movimiento | Activar con reducción habilitada | Sin zoom, vibración de cámara ni parpadeos
Música lenta en cargar | Iniciar al segundo nueve con ciclo de ocho | Fase inicial aproximada de un segundo
Reactivación | Volver a activar tras el cierre | Nueva época sin duplicar la anterior

Para documentar después de autorización registrar caso, revisión, entorno, condición, esperado, observado, evidencia, responsable y estado. Ninguna fila tiene resultado observado.
