# language: es
Característica: Gestionar tareas

  @scenario:crear-tarea-con-fecha @behavior:crear-tarea @story:gestionar-tareas-propias @story:organizar-tareas-en-listas @rule:una-lista-por-tarea
  Escenario: Añadir una tarea con fecha límite a la lista elegida
    Dado que existen las listas «Casa» y «Compras»
    Cuando que la persona usuaria añade «Comprar pan» con fecha límite del 30 de noviembre a «Compras»
    Entonces «Comprar pan» queda pendiente con fecha límite del 30 de noviembre
    Y la tarea pertenece únicamente a «Compras»

  @scenario:crear-tarea-sin-fecha @behavior:crear-tarea @story:gestionar-tareas-propias @story:organizar-tareas-en-listas
  Escenario: Añadir una tarea sin fecha límite
    Dado que existe la lista «Compras»
    Cuando que la persona usuaria añade «Comprar pan» a «Compras» sin indicar una fecha límite
    Entonces «Comprar pan» queda pendiente y sin fecha límite en «Compras»

  @scenario:consultar-tareas-de-la-lista-elegida @behavior:consultar-tareas @story:gestionar-tareas-propias @story:organizar-tareas-en-listas
  Escenario: Consultar tareas pendientes y completadas de una lista
    Dado que «Compras» contiene «Comprar pan», pendiente y con fecha límite del 30 de noviembre
    Y «Compras» contiene «Comprar leche», completada y sin fecha límite
    Y «Casa» contiene «Regar plantas»
    Cuando que la persona usuaria consulta las tareas de «Compras»
    Entonces se muestran «Comprar pan» como pendiente con fecha límite del 30 de noviembre y «Comprar leche» como completada sin fecha límite
    Y «Regar plantas» no aparece

  @scenario:editar-titulo-de-tarea @behavior:editar-tarea @story:gestionar-tareas-propias
  Escenario: Cambiar el título de una tarea
    Dado que existe una tarea titulada «Comprar pan»
    Cuando que la persona usuaria cambia su título a «Comprar pan integral»
    Entonces la tarea se titula «Comprar pan integral»

  @scenario:asignar-fecha-limite @behavior:editar-tarea @story:gestionar-tareas-propias
  Escenario: Establecer una fecha límite
    Dado que existe una tarea sin fecha límite
    Cuando que la persona usuaria establece el 30 de noviembre como fecha límite
    Entonces la tarea tiene como fecha límite el 30 de noviembre

  @scenario:cambiar-fecha-limite @behavior:editar-tarea @story:gestionar-tareas-propias
  Escenario: Cambiar una fecha límite
    Dado que existe una tarea con fecha límite del 30 de noviembre
    Cuando que la persona usuaria cambia la fecha límite al 1 de diciembre
    Entonces la tarea tiene como fecha límite el 1 de diciembre

  @scenario:quitar-fecha-limite @behavior:editar-tarea @story:gestionar-tareas-propias
  Escenario: Quitar una fecha límite
    Dado que existe una tarea con fecha límite del 30 de noviembre
    Cuando que la persona usuaria quita la fecha límite
    Entonces la tarea queda sin fecha límite

  @scenario:eliminar-tarea-existente @behavior:eliminar-tarea @story:gestionar-tareas-propias
  Escenario: Eliminar una tarea de su lista
    Dado que «Compras» contiene «Comprar pan» y «Comprar leche»
    Cuando que la persona usuaria elimina «Comprar pan»
    Entonces «Comprar pan» deja de existir
    Y «Comprar leche» sigue en «Compras»

  @scenario:mover-tarea-a-otra-lista @behavior:mover-tarea @story:organizar-tareas-en-listas @rule:una-lista-por-tarea
  Escenario: Mover una tarea a otra lista
    Dado que «Comprar pan» pertenece a «Casa»
    Y existe la lista «Compras»
    Cuando que la persona usuaria mueve «Comprar pan» a «Compras»
    Entonces la tarea aparece en «Compras»
    Y deja de aparecer en «Casa»

  @scenario:mover-tarea-a-su-lista-actual @behavior:mover-tarea @story:organizar-tareas-en-listas @rule:una-lista-por-tarea
  Escenario: Intentar mover una tarea a su lista actual
    Dado que «Comprar pan» pertenece a «Compras»
    Cuando que la persona usuaria intenta mover «Comprar pan» a «Compras»
    Entonces «Comprar pan» sigue perteneciendo únicamente a «Compras»
    Y figura una sola vez en la lista
