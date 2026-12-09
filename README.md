# 🚗💨 Windows 11 Theme — Tesla Roadster Flying Demonstration (`2602`)

<p align="center">
  <img src="assets/tesla-roadster-flying-car-demonstration-wallpaper.jpg" alt="Tesla Roadster Flying Car Demonstration Wallpaper" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/OS-Windows%2011-0078D6?style=for-the-badge&logo=windows11&logoColor=white" alt="Windows 11" />
  <img src="https://img.shields.io/badge/Shell-PowerShell%20WinRT-5391FE?style=for-the-badge&logo=powershell&logoColor=white" alt="PowerShell" />
  <img src="https://img.shields.io/badge/Package-.deskthemepack-111111?style=for-the-badge" alt="Theme Pack" />
</p>

Pacote completo de personalização para **Windows 11** inspirado no conceito futurista do **Tesla Roadster Flying Car Demonstration**. Reúne o pacote oficial de tema da área de trabalho (`.deskthemepack`), o papel de parede em alta definição e um script PowerShell automatizado via APIs nativas **WinRT** para aplicar a imagem diretamente na **tela de bloqueio**.

---

## 📦 O que está incluído

| Arquivo | Descrição |
| :--- | :--- |
| [`assets/tesla-roadster-flying.deskthemepack`](assets/tesla-roadster-flying.deskthemepack) | Pacote de tema nativo do Windows 11 para aplicar o visual da área de trabalho com um clique. |
| [`assets/tesla-roadster-flying-car-demonstration-wallpaper.jpg`](assets/tesla-roadster-flying-car-demonstration-wallpaper.jpg) | Wallpaper principal utilizado tanto no tema quanto na tela de bloqueio. |
| [`script/tesla-tela-bloqueio.ps1`](script/tesla-tela-bloqueio.ps1) | Script PowerShell que utiliza `Windows.System.UserProfile.LockScreen` para definir a tela de bloqueio sem alterar registros manualmente. |

---

## 📂 Estrutura do Repositório

```text
w11-theme-tesla-roadster-2602/
├── assets/
│   ├── tesla-roadster-flying.deskthemepack
│   └── tesla-roadster-flying-car-demonstration-wallpaper.jpg
├── script/
│   └── tesla-tela-bloqueio.ps1
└── README.md
```

---

## 🚀 Como Instalar e Aplicar

### 1. Clonar o repositório
```bash
git clone https://github.com/danhpaiva/w11-theme-tesla-roadster-2602.git
cd w11-theme-tesla-roadster-2602
```

### 2. Aplicar o Tema da Área de Trabalho (`.deskthemepack`)
1. Abra a pasta `assets/`.
2. Dê um **duplo clique** em `tesla-roadster-flying.deskthemepack`.
3. O Windows 11 aplicará automaticamente o papel de parede e as configurações visuais do pacote.

### 3. Aplicar a Tela de Bloqueio via PowerShell
Como arquivos `.deskthemepack` não alteram a tela de bloqueio por padrão no Windows 11, utilize o script incluído na pasta `script/`:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\script\tesla-tela-bloqueio.ps1
```

> **Dica:** Pressione **`Win + L`** logo após executar o comando para bloquear a sessão e conferir o resultado imediatamente.

---

## ⚙️ Observações Técnicas

- **Ajuste de caminho no script:** Certifique-se de que a variável `$ImagePath` dentro de `script/tesla-tela-bloqueio.ps1` aponta para o local onde você salvou `tesla-roadster-flying-car-demonstration-wallpaper.jpg` na sua máquina (ou utilize um caminho relativo baseado em `$PSScriptRoot`).
- **Contexto de execução:** O script deve ser executado na sessão do próprio usuário (não como conta `SYSTEM`), pois a API `LockScreen` atua sobre o perfil ativo.
- **Políticas corporativas (MDM / GPO):** Em dispositivos gerenciados por políticas de grupo que bloqueiam a personalização da tela de bloqueio, o Windows poderá negar a alteração.

---

## 🤝 Contribuições & Créditos

Criado e organizado por [@danhpaiva](https://github.com/danhpaiva).  
Sinta-se à vontade para abrir uma *issue* ou enviar sugestões de variações de resolução, ícones ou esquemas de cores!
