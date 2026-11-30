---
name: discovery
description: Descubre y acuerda conocimiento del dominio con el usuario para crear una ontología YAML desde una idea de producto o evolucionar una existente.
---

# Discovery

Antes de iniciar la conversación de descubrimiento, lee `../../ontology/metamodel.md`, `../../ontology/schema.json` y `../../ontology/example.yaml` desde el directorio de esta skill. Localiza el ejecutable `../../ontology/validate`. Si falta algún recurso, resuelve el acceso antes de empezar. Usa el contrato compartido para decidir cómo representar el conocimiento.

Si ya existe una ontología, lee su contenido y contrástalo con la necesidad planteada. Si partes de una idea nueva, identifica primero el objetivo del producto y quién participa.

- Haz preguntas progresivas. Prioriza las que cambien el significado del dominio o su comportamiento esperado. Cuando haya alternativas, explica sus consecuencias y cuestiona las decisiones que entren en conflicto con acuerdos previos.
- Expón las ambigüedades y contradicciones con ejemplos concretos. Confirma la interpretación con el usuario antes de incorporarla al YAML.
- Crea o modifica la ontología a medida que haya acuerdos. Conserva los IDs de los elementos que sigan representando el mismo conocimiento. Mantén las propuestas pendientes en la conversación. Si el usuario acepta aplazar una decisión, comprueba que el alcance acordado siga siendo coherente.

Cuando el alcance esté acordado, ejecuta `harness/ontology/validate RUTA_DE_LA_ONTOLOGIA` desde la raíz del repositorio. Resuelve los errores de formato y referencias. Si una corrección requiere decidir algo sobre el dominio, vuelve al diálogo con el usuario. Pide la aprobación final explícita solo después de una validación correcta. Presenta el alcance acordado y las decisiones aplazadas. Si cambia el YAML a raíz de la revisión, vuelve a validarlo y solicita de nuevo la aprobación.

El alcance termina en la ontología aprobada. Deja la generación de escenarios, la arquitectura técnica y la implementación de la aplicación para sus etapas correspondientes.
