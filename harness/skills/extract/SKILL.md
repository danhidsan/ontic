---
name: extract
description: Extrae o amplía la ontología de un proyecto existente mediante ingeniería inversa del proyecto completo o de una funcionalidad. Contrasta las evidencias con el usuario para acordar el comportamiento esperado.
---

# Extract

Desde la raíz del proyecto, lee `.ontic/ontology/metamodel.md`, `.ontic/ontology/schema.json` y `.ontic/ontology/example.yaml`. Localiza `.ontic/ontology/validate`. Usa estos recursos compartidos. Si el proyecto ya tiene una ontología, léela completa antes de proponer cambios. Si es nueva, usa la ruta indicada por el usuario o `ontology.yaml` en la raíz del proyecto.

- Delimita el alcance a partir de la petición. Revisa por funcionalidad el código fuente, los tests, la documentación y las especificaciones disponibles. Identifica actores, conceptos, relaciones, historias de usuario, comportamientos observables y reglas de negocio. Para cada propuesta, señala en la conversación la evidencia concreta que la sustenta, como una función, una aserción o un apartado de la especificación.
- Distingue lo que hace el código de lo que el producto debe hacer. Contrasta la implementación con lo que exigen los tests, las especificaciones y los acuerdos previos. Si difieren, muestra al usuario un caso concreto con ambos resultados y pregúntale cuál debe expresar la ontología. Si falta evidencia, pide una aclaración antes de inferir una regla o un objetivo.
- Revisa los hallazgos con el usuario en incrementos manejables. Incorpora al YAML el conocimiento de dominio acordado, incluido el comportamiento esperado que aún esté pendiente de implementación. Mantén en la conversación las discrepancias y las cuestiones abiertas. Si se aplaza una decisión, acuerda qué parte puede quedar completa con las referencias disponibles.
- Amplía la ontología existente en su sitio. Reutiliza los elementos compartidos y conserva sus IDs y referencias cuando mantengan su significado. Preserva el conocimiento ajeno al incremento. La ausencia de evidencia en los archivos revisados no justifica eliminar un acuerdo previo.

Edita únicamente la ontología del producto. Ejecuta `.ontic/ontology/validate RUTA_DE_LA_ONTOLOGIA` desde la raíz del repositorio sobre el documento completo. Corrige los errores de estructura o referencias y consulta al usuario si la corrección requiere una decisión de dominio. Tras una validación correcta, resume el alcance extraído, las diferencias con la implementación y las decisiones pendientes. Solicita aprobación explícita. Si la revisión cambia el YAML, vuelve a validarlo y a pedir aprobación.
