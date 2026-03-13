# Project B4 — Contratos Conectados (Solidity)

Proyecto de contratos inteligentes en Solidity que demuestra la comunicación entre contratos mediante interfaces. Incluye un **Sumador** que delega el almacenamiento del resultado en un contrato **Resultado**.

---

## Tecnologías

| Tecnología | Versión | Uso |
|------------|---------|-----|
| **Solidity** | ^0.8.24 | Lenguaje de los contratos |
| **SPDX** | LGPL-3.0-only | Licencia de los contratos |

No se usa framework (Hardhat, Foundry, Truffle) en el repositorio; los contratos se pueden compilar y desplegar con **Remix IDE**, **Foundry** o **solc** directamente.

---

## Arquitectura

```
project-b4/
├── README.md
├── Sender.sol                 # Contrato base (owner)
├── SCConectados/
│   ├── Sumador.sol            # Contrato que realiza sumas y llama a Resultado
│   ├── Resultado.sol          # Contrato que almacena el resultado
│   └── Interfaces/
│       └── IResultado.sol     # Interfaz para comunicar Sumador → Resultado
```

### Flujo de datos

1. Se despliega **Resultado** (almacena `resultado`).
2. Se despliega **Sumador** pasando el `address` de **Resultado** en el constructor.
3. El usuario llama `Sumador.addition(num1, num2)`.
4. **Sumador** calcula la suma y llama `IResultado(resultado).setResultado(suma)`.
5. **Resultado** actualiza su variable `resultado`, que se puede leer con `Resultado.resultado()`.

```
[Usuario] → addition(num1, num2) → [Sumador] → setResultado(suma) → [Resultado]
                                                                         ↓
                                                              resultado (uint256)
```

---

## Contratos y funciones

### 1. `Resultado.sol` (SCConectados/)

Contrato que guarda un único valor numérico.

| Función | Visibilidad | Descripción |
|---------|-------------|--------------|
| `setResultado(uint256 num_)` | external | Escribe el valor `num_` en la variable `resultado`. Cualquier dirección puede llamarla (uso educativo). |
| `resultado` | public (getter) | Variable de estado; Solidity genera un getter público para leer el valor. |

---

### 2. `Sumador.sol` (SCConectados/)

Contrato que suma dos números y delega el guardado del resultado a **Resultado** vía la interfaz **IResultado**.

| Elemento | Tipo | Descripción |
|----------|------|-------------|
| `resultado` | address | Dirección del contrato **Resultado** (configurada en el constructor). |
| `constructor(address resultado_)` | — | Inicializa el contrato con la dirección de **Resultado**. |
| `addition(uint256 num1_, uint256 num2_)` | external | Suma `num1_` y `num2_`, luego llama `IResultado(resultado).setResultado(suma)`. |

**Import:** `./Interfaces/IResultado.sol`

---

### 3. `IResultado.sol` (SCConectados/Interfaces/)

Interfaz que expone solo la función que **Sumador** necesita de **Resultado**.

| Función | Descripción |
|---------|-------------|
| `setResultado(uint256 num_)` | external | Firma que implementa **Resultado** y que usa **Sumador** para enviar la suma. |

---

### 4. `Sender.sol` (raíz)

Contrato auxiliar que guarda el `owner` (quien hace el deploy). No está conectado al flujo Sumador–Resultado.

| Elemento | Descripción |
|----------|-------------|
| `owner` | address público (solo educativo) de quien desplegó el contrato. |
| `constructor()` | Asigna `owner = msg.sender`. |

---

## Cómo utilizarlas

### Prerrequisitos

- Navegador (para Remix) **o**
- [Node.js](https://nodejs.org/) (opcional, para solc o frameworks) **o**
- [Foundry](https://book.getfoundry.sh/getting-started/installation) (opcional)

### Opción A: Remix IDE (recomendado para empezar)

1. Abre [remix.ethereum.org](https://remix.ethereum.org).
2. Crea una estructura de carpetas igual a la del repo:
   - `Sender.sol` en la raíz.
   - `SCConectados/Sumador.sol`, `SCConectados/Resultado.sol`.
   - `SCConectados/Interfaces/IResultado.sol`.
3. Pega el contenido de cada archivo en su correspondiente archivo en Remix.
4. En **Solidity Compiler**:
   - Compilador: **0.8.24** (o compatible).
   - Compilar.
5. En **Deploy & Run**:
   - Despliega primero **Resultado** (sin argumentos).
   - Copia la dirección del contrato **Resultado** desplegado.
   - Despliega **Sumador** pasando esa dirección en el campo del constructor.
   - Llama `addition(5, 3)` en **Sumador**.
   - En el contrato **Resultado** desplegado, lee `resultado` → debe ser **8**.

### Opción B: Compilador Solidity (solc)

```bash
# Instalar solc (ejemplo con npm)
npm install -g solc

# Compilar (ajustar rutas según tu sistema)
cd c:\blockchain\project-b4
solc --bin --abi SCConectados/Resultado.sol -o build/
solc --bin --abi SCConectados/Interfaces/IResultado.sol SCConectados/Sumador.sol -o build/
```

Los artefactos quedarán en `build/` para usar con web3/ethers o herramientas de deploy.

### Opción C: Foundry

```bash
# Instalar Foundry (ver getfoundry.sh)
forge init  # solo si creas proyecto nuevo

# Compilar
forge build

# Ajustar foundry.toml y estructura de carpetas para que coincida con SCConectados/ e Interfaces/
```

---

## Versiones y dependencias

| Dependencia | Versión | Notas |
|-------------|---------|--------|
| **Solidity** | ^0.8.24 | Contratos y interfaz. Compatible con 0.8.24 y superiores dentro de 0.8.x. |

No hay dependencias externas (npm, OpenZeppelin, etc.); solo el compilador Solidity.  
Si usas Remix, la versión se elige en la pestaña “Solidity Compiler”.

---

## Orden de despliegue y ejemplo de uso

1. **Desplegar Resultado**  
   - Constructor: sin parámetros.

2. **Desplegar Sumador**  
   - Constructor: `resultado_` = dirección del contrato **Resultado** del paso 1.

3. **Llamar a Sumador**  
   - `addition(10, 20)` → en **Resultado**, `resultado` debe ser **30**.

4. **Leer resultado**  
   - En la instancia de **Resultado**, llamar al getter `resultado()` (o leer la variable pública en la UI).

---

## Notas de seguridad (educativo)

- Las variables `address` y `owner` están en `public` a propósito para fines didácticos; en producción conviene limitar visibilidad y acceso.
- `Resultado.setResultado` puede ser llamada por cualquier dirección; en un diseño real se restringiría (por ejemplo solo el contrato **Sumador** o un `owner`).

---

## Licencia

SPDX-License-Identifier: LGPL-3.0-only (indicado en los archivos `.sol`).
