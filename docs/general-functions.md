# ⚙️ General Functions

General purpose utility functions.

## `checkport`

Check which service/process is listening on a specific port using `ss` and `grep`.

### Usage

```bash
checkport <port>
```

- `port`: The port number you want to check (e.g., 3000, 8080).

### Example

```bash
checkport 3000
```

## `addbash`

Append a block of code, script, or alias directly to your `~/.bashrc` and reload the shell configuration.

### Usage

```bash
addbash "<code>"
```

- `code`: The block of code, alias definition, or command you want to append.

### Example

```bash
addbash "alias ll='ls -la'"
```

## `cbr1`

Open the first `.cbr` file in alphabetical order from a directory using `mcomix`. It uses the current directory when no directory is provided.

### Usage

```bash
cbr1 [directory]
```

- `directory`: Optional directory that contains the `.cbr` files. Defaults to the current directory.

### Example

```bash
cbr1 ~/Comics
```

## `cbrall`

Open all `.cbr` files from a directory using `mcomix`. It uses the current directory when no directory is provided.

### Usage

```bash
cbrall [directory]
```

- `directory`: Optional directory that contains the `.cbr` files. Defaults to the current directory.

### Example

```bash
cbrall ~/Comics
```

## `mods`

Open the Balatro Mods directory in Steam Proton compatibility storage with the default file manager.

### Usage

```bash
mods
```

### Example

```bash
mods
```
