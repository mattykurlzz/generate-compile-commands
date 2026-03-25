# Purpose

qmeu native compilation and realistic lsp highlight for cross-platform development

# Usage

```
git clone git@github.com:mattykurlzz/generate-compile-commands.git external-scripts/generate-compile-commands
bash cmake/generate-riscv64-toolchain.sh     /path/to/your/riscv-gcc/sysroot     /path/to/your/riscv-gcc/bin/riscv64-unknown-linux-gnu-gcc     /path/to/your/riscv64-unknown-linux-gnu-g++     ./cmake
bash ./generate-compile_commands.sh ./cmake
```

# Licence 

See LICENCE.md
