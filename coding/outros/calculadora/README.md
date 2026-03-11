# 🧮 Calculadora Web Pro

Uma calculadora web moderna, pensada como projeto académico para a Universidade do Algarve.

Não é só uma calculadora básica — tem modo avançado com equações, funções trigonométricas, entrada por voz, histórico, e até um assistente de IA que explica os passos da resolução.

## ✨ Funcionalidades

- **Modo Básico** — as operações do dia-a-dia (somar, subtrair, multiplicar, dividir)
- **Modo Avançado** — equações, raízes, potências, trigonometria, logaritmos e mais
- **Histórico** — guarda os cálculos anteriores (no browser, via localStorage)
- **Entrada por Voz** — diz a expressão em português e ela é convertida automaticamente
- **Assistente IA** — explica passo-a-passo como resolver a expressão, ou dá uma dica
- **Tema Claro/Escuro** — alterna com um clique
- **Suporte LaTeX** — cola expressões em LaTeX (são reconhecidas automaticamente) e copia o resultado em LaTeX

## 🚀 Como Usar

1. Abre o ficheiro `index.html` no browser (duplo clique funciona!)
2. Escreve a expressão usando o teclado virtual ou o teclado físico
3. Carrega em `=` ou `Enter` para calcular

> **Nota:** É preciso ligação à internet para carregar as bibliotecas externas (math.js, MathLive, etc.), que vêm de CDN.

### Modo Avançado

Clica no botão **"Avançado"** no canto superior direito para desbloquear as funcionalidades extra:

- **Equações** — escreve uma equação com `=` (por exemplo `2x + 3 = 7`) e a calculadora resolve-a automaticamente
- **Frações** — usa o botão `□/□` para escrever frações de forma visual
- **Potências** — usa o botão `x□` para expoentes (por exemplo `2^8`)
- **Raízes** — raiz quadrada (`√□`) ou raiz enésima (`ⁿ√□`)
- **Trigonometria** — `sin`, `cos`, `tan` (e as inversas com o botão `⇧ Shift`)
- **Logaritmos** — `log` (base 10) e `ln` (natural)
- **Constantes** — `π` e `e` (número de Euler)
- **Fatorial** — `n!`
- **Variáveis** — `x` e `y` para equações
- **Graus/Radianos** — alterna entre `Rad` e `Deg` com o botão no canto

### Entrada por Voz 🎤

Clica no ícone do microfone (🎤) na barra de ferramentas e diz a expressão em português. A calculadora reconhece frases como:

| O que dizes | O que a calculadora entende |
|---|---|
| "dois mais três" | `2+3` |
| "dez dividido por cinco" | `10/5` |
| "quatro vezes sete" | `4*7` |
| "três ao quadrado" | `3^2` |
| "raiz quadrada de nove" | `sqrt(9)` |
| "seno de trinta" | `sin(30` |
| "logaritmo de cem" | `log(100` |
| "pi" | `pi` |
| "cinco por cento" | `5%` |
| "dois igual a x" | `2=x` |

> O reconhecimento de voz usa a Web Speech API do browser — funciona melhor no Chrome.

### Assistente IA 🤖

Do lado direito da calculadora tens dois botões de IA:

- **Explicar** — a IA explica passo-a-passo como resolver a expressão que escreveste
- **Dica** — dá-te uma pista sem revelar a resposta final

As explicações aparecem numa janela modal com fórmulas renderizadas visualmente. A IA usa a API gratuita da Pollinations, por isso não há limites de uso.

### Histórico 📜

- Cada vez que calculas algo, o resultado é guardado automaticamente
- Clica no ícone do relógio (🕐) para ver os cálculos anteriores
- Clica num item do histórico para restaurar a expressão e o resultado
- O histórico fica guardado no browser (localStorage) — mesmo que feches a página, os cálculos ficam lá

## 📁 Estrutura do Projeto

```
/
├── index.html      # Estrutura da página
├── style.css       # Formatação e design
├── script.js       # Lógica das operações
└── README.md       # Este ficheiro
```

## 🛠️ Tecnologias Usadas

| Tecnologia | Para quê |
|---|---|
| [math.js](https://mathjs.org/) | Avaliar expressões matemáticas |
| [nerdamer](https://nerdamer.com/) | Resolver equações algébricas |
| [MathLive](https://cortexjs.io/mathlive/) | Campo de input com renderização matemática |
| [Font Awesome](https://fontawesome.com/) | Ícones |
| [Google Fonts](https://fonts.google.com/) | Tipografia (Inter + JetBrains Mono) |
| [Pollinations AI](https://pollinations.ai/) | API de IA para explicações |

## 👤 Autor

**Fábio Felgueiras** · Universidade do Algarve · 2026
