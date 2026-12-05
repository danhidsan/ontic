# Ontic

Ontic es un harness de Ontology-Driven Development (ODD).

`discovery` permite acordar una ontología a partir de una idea, `extract` reconstruye el dominio de un proyecto existente, `specify` deriva escenarios Gherkin de la ontología acordada e `implement` lleva esos comportamientos al código con tests trazables.

## Requisitos

Usa Bash, curl, Git, tar, las utilidades habituales de Unix y un sistema de archivos con enlaces simbólicos. Los validadores necesitan Python 3 con PyYAML, jsonschema con soporte para Draft 2020-12 y gherkin-official. Puedes preparar un entorno dedicado fuera del proyecto y activarlo tanto para la instalación como para usar las skills.

```bash
python3 -m venv "$HOME/.venvs/ontic"
source "$HOME/.venvs/ontic/bin/activate"
python3 -m pip install PyYAML jsonschema gherkin-official
```

## Instalar o actualizar

Desde la raíz del proyecto destino, ejecuta el mismo comando para instalar la revisión actual de `main` o actualizar una instalación anterior.

```bash
set -o pipefail
curl -fsSL https://raw.githubusercontent.com/danhidsan/ontic/main/install.sh | bash
```

Para fijar una versión, sustituye el valor de `tag` por un tag publicado que incluya el instalador. Usa ese tag tanto para descargar el script como para seleccionar los recursos.

```bash
tag=v1.0.0
curl -fsSL "https://raw.githubusercontent.com/danhidsan/ontic/${tag}/install.sh" | bash -s -- "$tag"
```

El instalador valida los ejemplos antes de activar el paquete. Las skills aparecen en `.agents/skills/` como enlaces relativos a `.ontic/skills/`. El archivo `.ontic/VERSION` contiene el commit exacto del paquete. En una actualización se comprueba el contenido de `.ontic/` frente a esa revisión. Si aparece un conflicto, revisa y guarda tus cambios antes de volver a ejecutar el comando. Los documentos del producto se mantienen fuera de `.ontic/`.

## Implementar una funcionalidad

Desde la raíz del proyecto, invoca `$implement` en Codex e indica la historia, el comportamiento o los escenarios que quieres implementar. Puedes usar sus IDs y, si usas rutas propias, indicar dónde están la ontología y los archivos Gherkin.

> $implement Implementa el comportamiento `completar-tarea` y sus escenarios.

La skill lee la ontología, los escenarios relevantes y `technical.md` antes de editar el código. Deriva los tests a partir de los escenarios, conserva sus IDs para que puedas rastrear la cobertura y aplica TDD cuando es viable. También ejecuta los validadores de Ontic, los tests y las comprobaciones pertinentes del proyecto. Cualquier cambio en la ontología, los escenarios o el contexto técnico requiere tu autorización explícita.

### Contexto técnico del proyecto

Edita `technical.md` en la raíz del proyecto para dejar instrucciones persistentes sobre el stack, la arquitectura, las convenciones de implementación, los tests y las restricciones. Es Markdown libre y puedes adaptar las secciones de la plantilla a tu proyecto. Incluye los comandos de comprobación que deba usar el agente y las decisiones técnicas que deba respetar.

El instalador crea `technical.md` a partir de la plantilla cuando el archivo falta y conserva el contenido existente en cada actualización.

## Comprobar la instalación

Desde la raíz del proyecto puedes validar los ejemplos distribuidos con el harness.

```bash
.ontic/ontology/validate .ontic/ontology/example.yaml
.ontic/scenarios/validate .ontic/ontology/example.yaml .ontic/scenarios
```

Para validar el producto, pasa las rutas de su ontología y de su directorio de escenarios en lugar de las rutas de los ejemplos.
