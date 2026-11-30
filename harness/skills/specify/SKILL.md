---
name: specify
description: Deriva o actualiza escenarios Gherkin a partir de una ontología de producto existente. Úsala para especificar comportamiento observable, tanto al iniciar el producto como al evolucionarlo.
---

# Specify

Antes de especificar, localiza la ruta real de esta skill y lee `../../scenarios/specification.md` y `../../scenarios/example.feature` desde su directorio. Localiza `../../scenarios/validate`. Lee la ontología de producto y revisa los archivos `.feature` existentes. Usa las rutas del proyecto o las que indique el usuario. Si el destino aún no existe, coloca los escenarios en `scenarios/` junto a la ontología del producto.

- Usa los comportamientos, historias y reglas de la ontología para identificar los escenarios relevantes al alcance acordado. En una evolución, identifica los escenarios afectados y conserva el contenido y los IDs de los demás. Mantén los IDs de los escenarios actualizados cuya intención se conserve.
- Escribe o actualiza los archivos `.feature` según el contrato. Dialoga con el usuario cuando haya ambigüedad sobre cómo expresar el comportamiento acordado.
- Si una decisión de producto, una contradicción o una regla sin vínculo impide especificar un resultado, explica qué falta y solicita retomar ese punto en `discovery`. Deja pendiente el caso afectado hasta que se resuelva en la ontología.

Ejecuta `harness/scenarios/validate RUTA_ONTOLOGIA DIRECTORIO_ESCENARIOS` desde la raíz del proyecto, sobre todo el conjunto. Corrige los errores de los escenarios. Si el problema está en la ontología, deriva a `discovery`. Cuando el validador devuelva 0, presenta los cambios y solicita aprobación explícita. Si hay cobertura pendiente, identifica los elementos afectados y pide primero que el usuario acepte el alcance parcial. Tras cualquier cambio en los escenarios o en la ontología de entrada, vuelve a validar antes de pedir aprobación.

Edita únicamente la especificación Gherkin. Los cambios de ontología corresponden a `discovery`. La generación de tests y la implementación pertenecen a etapas posteriores.
