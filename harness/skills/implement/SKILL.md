---
name: implement
description: Implementa en el código funcionalidades definidas en la ontología del producto y sus escenarios Gherkin, con tests trazables.
---

# Implement

Desde la raíz del proyecto, lee `technical.md` antes de implementar y respeta sus decisiones. Si falta o no es accesible, resuelve el acceso antes de editar el código. Lee la ontología del producto y localiza los escenarios Gherkin relevantes. Usa las rutas del proyecto o las indicadas por el usuario y busca por defecto `ontology.yaml` y `scenarios/` junto a la ontología. Consulta `.ontic/ontology/metamodel.md` y `.ontic/scenarios/specification.md` para interpretar los contratos de Ontic.

- Delimita el alcance de la petición con los IDs de las historias, comportamientos o escenarios pertinentes. Usa los tags `@story:<id>`, `@behavior:<id>` y `@rule:<id>` para vincular los escenarios con la ontología.
- Revisa los puntos de entrada, el código y los tests existentes. Respeta la arquitectura, los patrones y las convenciones del proyecto. Toma las decisiones técnicas locales dentro de esas restricciones y elige la solución más sencilla que satisfaga el alcance.
- Si una contradicción entre las fuentes o un resultado sin especificar impide implementar un caso, identifica las referencias afectadas, pide aclaración y deja ese caso pendiente. Las diferencias entre la especificación y el código pueden ser parte del cambio solicitado. Modifica la ontología, los escenarios o `technical.md` solo con autorización explícita del usuario.
- Deriva los tests del contexto, la acción y los resultados observables de los escenarios. Reutiliza o amplía la cobertura existente y vincula los tests con el ID de `@scenario:<id>` mediante nombres, etiquetas u otro mecanismo de trazabilidad del proyecto. Cuando sea viable, escribe o ajusta primero los tests y comprueba que fallan por el comportamiento pendiente antes de implementar. Después verifica que pasan.

Ejecuta los validadores de Ontic sobre la ontología y el directorio completo de escenarios del producto, junto con los tests y las comprobaciones pertinentes del proyecto.

```sh
.ontic/ontology/validate RUTA_ONTOLOGIA
.ontic/scenarios/validate RUTA_ONTOLOGIA DIRECTORIO_ESCENARIOS
```

Resume lo implementado, los IDs de escenario cubiertos y el resultado de las comprobaciones. Indica los casos bloqueados y las comprobaciones que no se pudieron ejecutar.
