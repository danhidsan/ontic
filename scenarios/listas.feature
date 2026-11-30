# language: es
Característica: Gestionar listas

  @scenario:crear-lista-vacia @behavior:crear-lista @story:organizar-tareas-en-listas
  Escenario: Crear una lista vacía
    Dado que la persona usuaria gestiona sus tareas en una lista llamada «Casa»
    Cuando que crea una lista con el nombre «Compras»
    Entonces existe una lista vacía llamada «Compras»

  @scenario:renombrar-lista-existente @behavior:renombrar-lista @story:organizar-tareas-en-listas
  Escenario: Cambiar el nombre de una lista
    Dado que existe una lista llamada «Casa»
    Cuando que la persona usuaria la renombra a «Hogar»
    Entonces la lista se llama «Hogar»

  @scenario:eliminar-lista-con-tareas @behavior:eliminar-lista @story:organizar-tareas-en-listas @rule:una-lista-por-tarea
  Escenario: Eliminar una lista y sus tareas después del aviso
    Dado que «Casa» contiene una tarea pendiente y una completada
    Y «Compras» contiene la tarea «Comprar pan»
    Y se ha avisado a la persona usuaria de que se eliminarán las tareas de «Casa»
    Cuando que la persona usuaria elimina «Casa»
    Entonces «Casa» y ambas tareas dejan de existir
    Y «Comprar pan» sigue en «Compras»

  @scenario:impedir-eliminar-lista-sin-aviso @behavior:eliminar-lista @story:organizar-tareas-en-listas
  Escenario: Impedir el borrado sin aviso previo
    Dado que «Casa» contiene una tarea
    Y aún no se ha avisado a la persona usuaria de que se eliminarán las tareas de «Casa»
    Cuando que la persona usuaria inicia el borrado de «Casa»
    Entonces la lista y su tarea siguen existiendo mientras no se haya dado el aviso
