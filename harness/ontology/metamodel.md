# Metamodelo ontológico v0.1

Una ontología describe el dominio y su comportamiento esperado con independencia de la implementación. Se expresa en un documento YAML con `metamodelVersion: "0.1"` y las seis colecciones de la tabla. Todas deben estar presentes y pueden estar vacías.

Cada elemento de una colección tiene un `id` único en el documento, un `name` y una `description`. El ID identifica al elemento a través de sus revisiones. Al cambiar el nombre o la descripción, conserva el ID. Las referencias usan ese ID.

| Colección | Significado y conexiones |
|---|---|
| `actors` | Roles que participan en el dominio. |
| `concepts` | Entidades o ideas del dominio. `properties` describe sus propiedades mediante nombre y descripción, dentro del concepto al que pertenecen. |
| `relations` | Vínculos semánticos dirigidos. `source` y `target` identifican sus extremos. El nombre se lee del origen al destino. Se admiten actor a concepto, concepto a actor y concepto a concepto. |
| `userStories` | Objetivos de un actor. `actor` identifica al participante y `description` expresa su objetivo. |
| `behaviors` | Acciones observables. `userStories` identifica los objetivos que la acción ayuda a cumplir. `preconditions` recoge las condiciones previas. Cada entrada de `transitions` identifica el `concept` afectado y describe el cambio de estado en `description`. `effects` recoge otras consecuencias observables. `businessRules` identifica las reglas aplicables. |
| `businessRules` | Restricciones e invariantes. `description` formula la restricción y `scope` describe dónde y cuándo aplica. |

Las relaciones describen vínculos del dominio, como que una lista contiene tareas. Los campos de referencia expresan conexiones propias de cada artefacto. Cuando una precondición depende de una regla ya descrita, referencia la regla y evita repetir su formulación.

Las condiciones, los cambios de estado, los efectos y las restricciones se describen en lenguaje de dominio. La coherencia de esas descripciones se revisa con el usuario.

## Validación

`schema.json` define la estructura. El ejecutable `validate` comprueba también la unicidad de los IDs, la existencia y el tipo de los destinos, y las combinaciones permitidas de extremos en las relaciones.

Desde la raíz del repositorio, ejecuta `./harness/ontology/validate harness/ontology/example.yaml`. El validador requiere Python 3 con PyYAML y jsonschema instalados en el intérprete que lo ejecuta. Devuelve 0 para una ontología válida, 1 si la validación falla y 2 ante un problema de uso, lectura o configuración.
