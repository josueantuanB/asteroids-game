#!/usr/bin/env bash
# Despliegue simulado: valida la estructura de Barahona-Antuan.
# Si alguna comprobación falla, termina con código 1.

cd "$(dirname "$0")/.." || exit 1   # trabaja siempre desde la raíz del repositorio

BASE="Barahona-Antuan"
CARPETAS="controladores modelos servicios"
ARCHIVOS="controladores/principal.md controladores/secundario.md
modelos/usuario.md modelos/producto.md
servicios/autenticacion.md servicios/notificaciones.md"
FALLIDAS=0

# Muestra el resultado de una comprobación y cuenta las que fallan.
resultado() { # $1 = nombre, $2 = errores encontrados
  if [ "$2" -eq 0 ]; then
    echo "  => $1: CORRECTA"
  else
    echo "  => $1: FALLIDA ($2 error/es)"
    FALLIDAS=$((FALLIDAS + 1))
  fi
  echo
}

echo "== Comprobación 1: existencia de las 3 carpetas =="
err=0
for c in $CARPETAS; do
  if [ -d "$BASE/$c" ]; then
    echo "  [OK]    $BASE/$c/"
  else
    echo "  [FALTA] $BASE/$c/"; err=$((err + 1))
  fi
done
resultado "Comprobación 1" "$err"

echo "== Comprobación 2: existencia de los 6 archivos .md =="
err=0
for a in $ARCHIVOS; do
  if [ -f "$BASE/$a" ]; then
    echo "  [OK]    $BASE/$a"
  else
    echo "  [FALTA] $BASE/$a"; err=$((err + 1))
  fi
done
resultado "Comprobación 2" "$err"

echo "== Comprobación 3: disponibilidad de Bash y acceso al directorio =="
err=0
if command -v bash >/dev/null 2>&1; then
  echo "  [OK]    Bash disponible: $(bash --version | head -n 1)"
else
  echo "  [FALLO] Bash no está disponible"; err=$((err + 1))
fi
if [ -r "$BASE" ] && [ -x "$BASE" ]; then
  echo "  [OK]    Acceso al directorio $(pwd)/$BASE"
else
  echo "  [FALLO] Sin acceso al directorio $BASE"; err=$((err + 1))
fi
resultado "Comprobación 3" "$err"

echo "== Resultado final =="
if [ "$FALLIDAS" -eq 0 ]; then
  echo "DESPLIEGUE SIMULADO EXITOSO: las 3 comprobaciones pasaron."
else
  echo "DESPLIEGUE CANCELADO: $FALLIDAS comprobación(es) fallaron."
  exit 1
fi
