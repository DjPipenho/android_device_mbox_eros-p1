# Device tree para ATV-X3PLUS (eros-p1) — Allwinner H616 / sun50iw9p1

Árbol de dispositivo para compilar LineageOS 20 (Android 13) en esta caja.

> **Estado: NO COMPILADO NI ARRANCADO TODAVÍA.** Está escrito a partir de
> valores medidos en el hardware real, pero **nada de esto se probó en un
> build**. Un árbol que compila no es un árbol que arranca — este proyecto
> aprendió eso con cinco kernels que compilaron limpio y nunca bootearon.

---

## Por qué existe

El device tree del T95 (`lineage-on-allwinner/android_device_mbox_t95`) hace:

```make
include device/allwinner/cupid-common/BoardConfigCommon.mk
```

y **ese repo nunca se publicó**. Se buscó en las dos organizaciones que tienen
material de esta plataforma:

| repo | estado |
|---|---|
| `lineage-on-allwinner/android_device_mbox_t95` | 11 KB, real (pero es OTRA caja) |
| `lineage-on-allwinner/android_vendor_allwinner_cupid-common` | 16 MB, **blobs reales** |
| `allwiner-h313-devs/android_device_allwinner_cupid-common` | **0 KB — VACÍO** |
| `allwiner-h313-devs/android_vendor_allwinner_cupid-common` | **0 KB — VACÍO** |
| `allwiner-h313-devs/android_hardware_aw` | 521 KB, **fuentes de HALs** |

O sea: existen los blobs y las fuentes de HALs, pero **la receta común no**.
Este árbol la reconstruye.

## Qué está verificado y qué no

Cada valor en los `.mk` lleva una marca. **Leerlas antes de confiar:**

- **`[MEDIDO]`** — sale del hardware o de su respaldo, con la herramienta
  indicada en el comentario. Es el grueso del árbol.
- **`[ARBOL]`** — leído del device tree publicado de `eros-p1` o del T95.
- **`[ESTANDAR]`** — convención de AOSP/LineageOS. **Son las únicas que no
  salen de una medición: si algo falla, mirar estas primero.**

### Lo medido, y con qué

| dato | valor | de dónde |
|---|---|---|
| header del boot | v2, page 2048, base `0x40078000`, tags `0xfff88100`, DTB adentro | `rearmar-boot.py info` sobre `boot-stock.img` |
| `super` | 2.147.483.648 B, grupo **`sb`** (no `*_dynamic_partitions`) | `extraer-de-super.py` sobre el respaldo |
| `system` | 1.426.333.696 B, LINEAR desde el sector 2048 | idem |
| `vendor` / `product` | 140.836.864 / 122.920.960 B | idem |
| `boot` / `recovery` | 33.554.432 B cada una, **recovery es partición propia** | tabla de particiones |
| ABI | `armeabi-v7a`, sin `lib64` ni en system ni en vendor | `getprop` + listado de `vendor.img` |
| kernel | arm64 real (`CONFIG_ARM64=y`, `CONFIG_64BIT=y`, `CONFIG_COMPAT=y`) | IKCONFIG embebido en el `Image` de fábrica |
| VNDK | 29 (`ro.vndk.version`, `first_api_level`) | `getprop` |
| AVB | desactivado; sin `AW_CERT!` (bytes 1984..1991 en cero) | inspección del boot.img |
| SELinux | **Enforcing funciona**: solo 2 denegaciones, ambas de un HAL inexistente | probado en la caja con reversión automática |

## Las dos trampas que este árbol ya evita

**1. El toolchain.** El kernel de este SoC **solo arranca compilado con Linaro
GCC 5.3.1-2016.05** — el que nombra el banner de fábrica. Con GCC 9/11 compila
limpio y **no arranca**. Cinco builds lo confirmaron. Hay PR abierto
documentándolo en el repo del kernel.

**2. El grupo de `super` se llama `sb`.** No `<algo>_dynamic_partitions` como
en casi todos los device trees. Cualquier plantilla copiada de otro equipo
falla ahí.

## Lo que falta, dicho claramente

- **El DTS de esta placa no existe.** El único DTS de caja de TV publicado para
  el SoC es `sun50iw9p1-t95-5g.dts`, que es **otra placa**. Mientras tanto se
  usa el DTB de fábrica como prebuilt (`prebuilt/dtb.img`), que es la fuente de
  verdad de *esta* placa. Escribir el DTS propio es el trabajo pendiente más
  valioso: desbloquea también cualquier salto de versión de kernel.
- **`vendor/mbox/eros-p1`** — los blobs. Hay que extraerlos de la caja con
  `extract-files.sh`, o adaptar `cupid-common` (16 MB, publicado).
- **WiFi `ssv6x5x`**: no está en ningún árbol público de kernel. Fuente en
  `OpenIPC/ssv6x5x`. La caja se administra por ethernet, así que no bloquea.
- **Bluetooth**: esta unidad **no lo tiene** — el HAL de fábrica corre pero
  `/sys/class/bluetooth` está vacío. Apagado a nivel producto.

## Sobre `eros-p1` como nombre

Es el **diseño de referencia** de Allwinner, no un producto. Otras cajas
comparten el codename con periféricos distintos. La prueba está en esta misma
unidad: el vendor trae el HAL de Bluetooth de la referencia y el chip no
existe. Tratar este árbol como "el device tree de todas las eros-p1" sería un
error.
