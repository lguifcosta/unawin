# unawin  
  
Ferramenta simples em **Bash** para criar uma ISO modificada do **Windows 10 / Windows 11** adicionando automaticamente  
um arquivo **autounattend.xml**, permitindo instalações não interativas (automáticas).  
  
O foco é facilitar testes, laboratórios e ambientes de VM (QEMU, VirtualBox, etc.).  
  
---  
  
## O que é o autounattend.xml?  
  
O `autounattend.xml` é um arquivo de resposta usado pelo instalador do Windows.  
  
Ele permite:  
- Automatizar a instalação do Windows  
- Pular telas de idioma, licença e região  
- Criar usuários automaticamente  
- Definir usuários
- Configurar layout de teclado  
- Executar scripts pós-instalação  
- Ajustar opções de privacidade  
- Remove programas desnecessários
- Instalar programas
- Configura quesitos de performance
  
Em resumo: **instala o Windows sozinho**.  
  
---  
  
## Como criar um autounattend.xml (recomendado)  
  
A forma mais fácil (e segura) é usar o gerador online:  
  
👉 **[https://schneegans.de/windows/unattend-generator/](https://schneegans.de/windows/unattend-generator/)**  
  
Esse site:  
- Gera XML válido  
- Funciona para Windows 10 e 11  
- Evita erros comuns de sintaxe  
- Ideal para iniciantes  
  
Após gerar, salve o arquivo como quiser (ex: `autounattend.xml`, `dev.xml`, `lab.xml`).  
  
> O `unawin` renomeia automaticamente para `autounattend.xml` internamente.  
  
---  
  
## Requisitos  
  
Antes de usar, instale:  
  
- `bash`  
- `p7zip`  
- `mkisofs` (ou `genisoimage`)  
  
Exemplo (Arch / Manjaro):  
```bash  
sudo pacman -S p7zip cdrtools  
````  
  
---  
  
## Instalação  
  
```bash  
git clone https://github.com/lguifcosta/unawin.git  
cd unawin  
./install.sh  
```  
  
O comando `unawin` será instalado em:  
  
```  
~/.local/bin/unawin  
```  
  
Certifique-se de que `~/.local/bin` está no seu `PATH`.  
  
---  
  
## Uso  
  
```bash  
unawin [ISO_DO_WINDOWS] -x [XML] [-o ISO_SAIDA]  
```  
  
### Exemplos  
  
ISO + XML:  
  
```bash  
unawin Win11.iso -x autounattend.xml  
```  
  
Definindo ISO de saída:  
  
```bash  
unawin Win11.iso -x dev.xml -o Win11_DEV.iso  
```  
  
Flags podem ser usadas **em qualquer ordem**:  
  
```bash  
unawin -x lab.xml Win10.iso  
```  
  
---  
  
## Observações Importantes  
  
* Esta ferramenta **recria a ISO do Windows**  
* Para ambientes reais ou produção, o uso com **Ventoy + autounattend externo** é mais seguro  
* Para testes em VM (QEMU), funciona corretamente  
* Não modifique arquivos dentro de `efi/` ou `sources/` manualmente  
  
---  
  
## Aviso  
  
Este projeto é educacional e voltado para:  
  
* Estudos  
* Laboratórios  
* Ambientes de teste  
* Automação de VMs  
  
Não há garantia de compatibilidade com todos os hardwares físicos.  
  
---  
  
## Licença  
  
MIT
