# Contrato de escenarios v0.1

Los archivos UTF-8 con extensión `.feature` describen ejemplos observables derivados de una ontología de producto. Cada archivo agrupa escenarios de una capacidad del dominio. Conserva el ID de un escenario cuando su intención se mantiene, incluso si lo renombras o lo mueves.

## Estructura

Usa Gherkin estándar en inglés o español. Para español declara `# language: es` en la primera línea. Cada archivo contiene una característica con nombre y uno o más escenarios simples con nombre. Cada escenario contiene, en orden, un bloque para el contexto, uno para la acción y uno para el resultado observable. Usa `Given`, `When`, `Then` o sus equivalentes en español. `And` y `But` continúan el bloque anterior.

`Background`, `Rule` y `Scenario Outline` quedan aplazados en esta versión.

## Trazabilidad

Pon los tags de trazabilidad directamente en el escenario. El formato de los IDs es el del contrato ontológico, y las referencias usan los valores del YAML.

| Tag | Regla |
|---|---|
| `@scenario:<id>` | Exactamente uno y único en todos los archivos del directorio validado. |
| `@behavior:<id>` | Exactamente uno. Identifica la acción principal del escenario. |
| `@story:<id>` | Al menos uno si el comportamiento tiene historias vinculadas. Cada historia citada debe estar vinculada a ese comportamiento. |
| `@rule:<id>` | Cero o más. Cada regla citada debe estar vinculada al comportamiento y comprobarse mediante el resultado del escenario. |

Un tag de trazabilidad no puede repetirse en el mismo escenario. Los demás tags de Gherkin pueden usarse como etiquetas informativas.

## Semántica y cobertura

Describe el éxito, las restricciones y los casos límite relevantes usando el lenguaje del dominio. Cada resultado debe estar respaldado por la ontología. Si solo se ha definido una restricción, el escenario puede comprobarla sin concretar un aviso, canal o respuesta que siga pendiente de acordar.

Una referencia válida aporta cobertura de trazabilidad para el comportamiento o la regla citada. La revisión con el usuario comprueba que los pasos realmente demuestran lo que indican los tags y que los casos relevantes están representados. Si una regla carece de un vínculo ontológico que permita especificarla, lleva ese punto a `discovery`.

## Validación

Ejecuta desde la raíz del proyecto:

```sh
./harness/scenarios/validate harness/ontology/example.yaml harness/scenarios
```

El primer argumento es el YAML de la ontología y el segundo es el directorio que se recorre de forma recursiva para buscar archivos `.feature`. Se requiere Python 3 con PyYAML, jsonschema y gherkin-official. El validador reutiliza el validador ontológico y aplica las convenciones al árbol del parser oficial de Gherkin.

El código de salida es 0 si se cumple el contrato, 1 si hay errores en la ontología o en los escenarios y 2 ante problemas de uso, dependencias o lectura. La cobertura incompleta se informa por separado y permite una aprobación parcial si el usuario acepta explícitamente las brechas.
