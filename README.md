# 🚀 MPrime Docker - Participação Simplificada no GIMPS

Uma solução completa, automatizada e multiplataforma para participar do projeto GIMPS (Great Internet Mersenne Prime Search) utilizando containers Docker.

> ⚡ Instale, configure uma vez e deixe rodando para sempre.

---

## 🌍 Sobre o GIMPS

O GIMPS é um dos maiores projetos de computação distribuída do mundo, responsável pela descoberta dos maiores números primos já encontrados.

Você contribui simplesmente emprestando o poder de processamento do seu computador.

---

## 🎯 Objetivo deste Repositório

Este projeto existe para:

* Eliminar complexidade de instalação
* Automatizar execução do MPrime
* Garantir persistência via Docker
* Permitir uso contínuo e confiável
* Servir como porta de entrada para novos participantes

---

## 🧠 Filosofia

Se este projeto for mais difícil do que o método oficial:

> ❌ Ele falhou

Se for mais simples, rápido e confiável:

> ✅ Ele cumpre seu propósito

---

## 📦 Estrutura do Projeto

```
mprime-docker/
├── data/              # Dados persistentes do MPrime
├── scripts/           # Scripts de controle
├── linux/             # Setup automatizado Linux
├── windows/           # Setup automatizado Windows
├── docker-compose.yml # Orquestração
└── README.md
```

---

## ⚙️ Requisitos do Sistema

### 💻 Hardware mínimo

* CPU: 2 núcleos (recomendado 4+)
* RAM: 2 GB (recomendado 4+)
* Disco: 2 GB livres (mínimo absoluto)

---

### 📊 Consumo real do projeto

| Componente          | Uso aproximado                                   |
| ------------------- | ------------------------------------------------ |
| Docker              | ~500 MB – 1 GB                                   |
| Imagem do container | ~100 MB                                          |
| Repositório clonado | ~1–5 MB                                          |
| Dados do MPrime     | 50 MB → vários GB (depende do tempo de execução) |
| RAM em execução     | ~300–500 MB                                      |
| CPU                 | 100% de 1 ou mais núcleos                        |

---

## 🔥 IMPORTANTE SOBRE USO DE CPU

O MPrime foi feito para:

> 💥 Usar o máximo de CPU disponível

Por padrão neste projeto:

* Uso inicial: **1 núcleo** (limite `cpus` no `docker-compose.yml`)
* Configurável com `./scripts/set-cpu.sh <núcleos>`, que grava o limite
  em `.env` para ele sobreviver a recriação do container e reboot

---

## 🌡️ Impacto no sistema

* Aumenta uso de CPU constantemente
* Pode elevar temperatura
* Pode impactar desempenho geral

👉 Recomendado:

* Limitar cores durante uso do PC
* Usar mais cores durante madrugada

---

## 🚀 Instalação

---

### 🐧 Linux

```bash
cd linux
chmod +x setup.sh
./setup.sh
```

O script:

* Instala Docker (se necessário)
* Configura permissões
* Inicia o container automaticamente

---

### 🪟 Windows

Abra PowerShell como administrador:

```powershell
cd windows
.\setup.ps1
```

Requisitos:

* Docker Desktop instalado (WSL2)

O container é Linux, então o script baixa o mprime Linux64 para a pasta
`data/` e abre o menu de configuração dentro de um container temporário.
Não é o `prime95.exe` do Windows.

---

## 🔧 Configuração Inicial

Execute apenas uma vez:

```bash
./scripts/config.sh
```

Você irá definir:

* Usuário do GIMPS
* Tipo de contribuição
* Preferências de uso

---

## ▶️ Uso

### Iniciar

```bash
./scripts/start.sh
```

### Parar

```bash
./scripts/stop.sh
```

Atenção: com `restart: unless-stopped`, container parado manualmente
**não volta sozinho** no reboot. Para religar, rode `./scripts/start.sh`.

---

## 🧠 Controle de CPU

```bash
./scripts/set-cpu.sh 1
./scripts/set-cpu.sh 2
```

---

## ⏱️ Automação por horário (recomendado)

```bash
crontab -e
```

Exemplo:

```bash
# Madrugada (mais performance)
0 0 * * * /caminho/scripts/set-cpu.sh 2

# Durante uso normal
0 8 * * * /caminho/scripts/set-cpu.sh 1
```

---

## 🔄 Execução contínua

O container usa:

```yaml
restart: unless-stopped
```

Ou seja:

* Reinicia automaticamente
* Continua após reboot
* Zero manutenção

---

## 📊 Persistência

Tudo fica salvo em:

```
./data/
```

Inclui:

* Configuração
* Progresso
* Resultados

👉 Você pode mover essa pasta entre máquinas

---

## 🧩 Escalabilidade

Para usar em múltiplos computadores:

1. Clone o repositório
2. Execute setup
3. Configure

Pronto.

---

## 🔐 Segurança

* Comunicação direta com servidores oficiais
* Nenhum dado sensível coletado
* Execução isolada via Docker

---

## 🏁 Resultado

Você estará contribuindo com:

* Ciência computacional global
* Descoberta de novos números primos
* Um dos maiores projetos distribuídos da história

---

## 🔗 Links Oficiais

* https://www.mersenne.org
* https://www.mersenneforum.org

---

## ⚠️ Aviso Final

Este projeto **não substitui o GIMPS**.

Ele apenas remove barreiras técnicas.

O processamento continua sendo seu.
