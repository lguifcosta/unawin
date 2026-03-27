# unawin

Ferramenta para criar uma ISO modificada do **Windows 10 / Windows 11** adicionando automaticamente um arquivo **autounattend.xml**, permitindo instalações não interativas (automáticas).

O foco é facilitar testes, laboratórios e ambientes de VM (QEMU, VirtualBox, etc.).

---

## O que é o autounattend.xml?

O `autounattend.xml` é um arquivo de resposta usado pelo instalador do Windows.

Ele permite:
- Automatizar a instalação do Windows
- Pular telas de idioma, licença e região
- Criar usuários automaticamente
- Configurar layout de teclado
- Executar scripts pós-instalação
- Ajustar opções de privacidade
- Remover programas desnecessários
- Instalar programas
- Configurar quesitos de performance

Em resumo: **instala o Windows sozinho**.

---

## Como criar um autounattend.xml (recomendado)

A forma mais fácil (e segura) é usar o gerador online:

**https://schneegans.de/windows/unattend-generator/**

Esse site:
- Gera XML válido
- Funciona para Windows 10 e 11
- Evita erros comuns de sintaxe
- Ideal para iniciantes

Após gerar, salve o arquivo como quiser (ex: `autounattend.xml`, `dev.xml`, `lab.xml`).

> O `unawin` renomeia automaticamente para `autounattend.xml` internamente.

---

## Estrutura do projeto

```
unawin/
├── linux/
│   ├── unawin       # script principal (Bash)
│   └── install.sh   # instalador
└── windows/
    ├── unawin.ps1   # script principal (PowerShell)
    └── install.ps1  # instalador
```

---

## Linux

### Requisitos

- `bash`
- `p7zip`
- `mkisofs` (ou `genisoimage`)

Exemplo (Arch / Manjaro):
```bash
sudo pacman -S p7zip cdrtools
```

### Instalação

```bash
git clone https://github.com/SEU_USUARIO/unawin.git
cd unawin/linux
./install.sh
```

O comando `unawin` será instalado em `~/.local/bin/unawin`. Certifique-se de que `~/.local/bin` está no seu `PATH`.

### Uso

```bash
unawin [ISO_DO_WINDOWS] -x [XML] [-o ISO_SAIDA]
```

**Exemplos:**

```bash
# ISO + XML (saída padrão: output.iso)
unawin Win11.iso -x autounattend.xml

# Definindo ISO de saída
unawin Win11.iso -x dev.xml -o Win11_DEV.iso

# Flags em qualquer ordem
unawin -x lab.xml Win10.iso
```

---

## Windows

### Requisitos

Nenhum — o instalador cuida de tudo automaticamente via **Chocolatey**.

Dependências instaladas automaticamente:
- [7-Zip](https://www.7-zip.org/) — extração da ISO
- [Windows ADK](https://learn.microsoft.com/windows-hardware/get-started/adk-install) — ferramenta `oscdimg` para recriar a ISO

> Se o Chocolatey ainda não estiver presente na máquina, o instalador o instala antes de prosseguir.

### Instalação

Abra o PowerShell **como administrador** e execute:

```powershell
git clone https://github.com/SEU_USUARIO/unawin.git
cd unawin\windows
.\install.ps1
```

O script:
1. Instala o Chocolatey (se necessário)
2. Instala as dependências via `choco`
3. Copia `unawin.ps1` e um wrapper `unawin.cmd` para `%USERPROFILE%\AppData\Local\Microsoft\WindowsApps` (já no PATH por padrão)

### Uso

```powershell
unawin [ISO_DO_WINDOWS] -Xml [XML] [-Output ISO_SAIDA]
```

**Exemplos:**

```powershell
# ISO + XML (saída padrão: output.iso)
unawin Win11.iso -Xml autounattend.xml

# Definindo ISO de saída
unawin Win11.iso -Xml dev.xml -Output Win11_DEV.iso
```

---

## Observações Importantes

- Esta ferramenta **recria a ISO do Windows**
- Para ambientes reais ou produção, o uso com **Ventoy + autounattend externo** é mais seguro
- Para testes em VM (QEMU, VirtualBox), funciona corretamente
- Não modifique arquivos dentro de `efi/` ou `sources/` manualmente

---

## Aviso

Este projeto é educacional e voltado para:

- Estudos
- Laboratórios
- Ambientes de teste
- Automação de VMs

Não há garantia de compatibilidade com todos os hardwares físicos.

---

## Licença

MIT
