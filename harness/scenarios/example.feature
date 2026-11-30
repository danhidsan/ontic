# language: es
Característica: Completar tareas

  @scenario:completar-tarea-pendiente @behavior:completar-tarea @story:registrar-progreso
  Escenario: Una tarea pendiente pasa a completada
    Dado que existe una tarea pendiente en una lista
    Cuando la persona usuaria marca la tarea como completada
    Entonces la tarea queda completada
    Y deja de figurar entre las tareas pendientes de la lista

  @scenario:tarea-ya-completada @behavior:completar-tarea @story:registrar-progreso @rule:solo-tareas-pendientes
  Escenario: Una tarea completada no se puede volver a completar
    Dado que existe una tarea completada en una lista
    Cuando la persona usuaria intenta volver a completarla
    Entonces se impide volver a completar la tarea
    Y la tarea sigue completada
