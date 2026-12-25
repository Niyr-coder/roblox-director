# Control y cámara de F-001

Dispositivo principal · {dispositivo}

Describir qué se controla, qué debe mantenerse visible y qué decisiones dependen de la precisión. Si la experiencia carece de avatar jugable, documentar el foco y las entradas de interfaz y omitir locomoción innecesaria.

| Estado | Dueño de entrada | Dueño de cámara | Qué cancela | Qué recupera |
|---|---|---|---|---|
| Aparición | Espera de vida | Sistema existente | Intención vieja | Personaje vigente |
| Exploración | Controlador base | Por decidir | Según modalidad | Movimiento libre |
| Menú | Navegación | Según proyecto | Acción retenida | Foco válido |
| Plano | Omitir | Director temporal | Apuntado | Contexto aún activo |
| Muerte | Estado de vida | Respawn o espectador | Tokens anteriores | Nueva vida |

## Parámetros que necesitan una decisión
- Teclado, táctil y mando. Controles alternativos, campos de texto, entrada simultánea, reconexión y foco.
- Motor elegido y alternativa, orientación, velocidad en studs/s, frenado, escala, salto, suelo, plataformas y fuerzas externas.
- Encuadre, zoom, oclusión, propiedad temporal, puntería y sustitución de CurrentCamera.
- Qué predice el cliente, qué confirma el servidor y qué efectos no pueden duplicarse.
- Movimiento reducido, sensibilidad, accesibilidad y salida por dispositivo.

## Memoria y revisión pendiente
Referencias visuales y de movimiento con ángulo e instante, alternativas, criterios, conflictos, decisión, incidencia previa y siguiente cambio permitido. Preparar casos extremos sin ejecutarlos. Recoger evidencia únicamente cuando lo pida el usuario.

## Contrato de experiencia

Pantalla y generación ___ · operación y revisión ___ · dueño de entrada y cámara ___ · selección al abrir ___ · salida durante espera ___ · foco de retorno si desaparece el elemento ___ · respuesta tardía ___ · señal alternativa accesible ___ · recurso que se libera al cerrar ___

Caso pendiente por dispositivo ___ · resultado esperado ___ · evidencia pendiente ___
