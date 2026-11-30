# language: es
Característica: Cambiar el estado de las tareas

  @scenario:completar-tarea-pendiente @behavior:completar-tarea @story:gestionar-tareas-propias
  Escenario: Completar una tarea pendiente
    Dado que existe una tarea pendiente
    Cuando que la persona usuaria la marca como completada
    Entonces la tarea pasa a completada

  @scenario:tarea-ya-completada @behavior:completar-tarea @story:gestionar-tareas-propias
  Escenario: Intentar completar una tarea ya completada
    Dado que existe una tarea completada
    Cuando que la persona usuaria intenta volver a completarla
    Entonces la tarea sigue completada

  @scenario:reabrir-tarea-completada @behavior:reabrir-tarea @story:gestionar-tareas-propias
  Escenario: Volver a marcar como pendiente una tarea completada
    Dado que existe una tarea completada
    Cuando que la persona usuaria vuelve a marcarla como pendiente
    Entonces la tarea pasa a pendiente

  @scenario:reabrir-tarea-pendiente @behavior:reabrir-tarea @story:gestionar-tareas-propias
  Escenario: Intentar reabrir una tarea pendiente
    Dado que existe una tarea pendiente
    Cuando que la persona usuaria intenta reabrirla
    Entonces la tarea sigue pendiente
