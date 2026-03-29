# 📂 Diretório de Dados do MPrime

Este diretório contém todos os arquivos essenciais para o funcionamento do MPrime.

⚠️ **Não delete este diretório após configuração**

---

## 📦 Conteúdo

### 🔧 Executáveis

* `mprime` → binário principal
* `libgmp.so*` → biblioteca matemática

---

### ⚙️ Configuração

* `prime.txt` → configuração do cliente
* `worktodo.txt` → tarefas atuais
* `results.txt` → resultados enviados

---

### 💾 Progresso

Arquivos como:

```
pXXXXXXXX
pXXXXXXXX.bu
```

São checkpoints.

👉 Permitem retomar cálculos sem perder progresso

---

### 📜 Logs

* `prime.log`
* `mprime.txt`

---

## 📊 Crescimento de uso de disco

O espaço pode variar conforme o tempo:

| Tempo de uso | Espaço típico |
| ------------ | ------------- |
| Inicial      | ~50 MB        |
| Médio prazo  | 100 MB – 1 GB |
| Longo prazo  | 1 GB+         |

---

## 🔄 Persistência no Docker

Este diretório é montado no container:

```yaml
volumes:
  - ./data:/mprime
```

Isso significa:

* Container pode ser recriado
* Dados permanecem intactos

---

## 🚫 Não faça isso

* Não delete arquivos `.bu`
* Não altere `worktodo.txt` sem conhecimento
* Não remova `mprime`

---

## 🧠 Portabilidade

Você pode copiar essa pasta para outro computador e continuar o processamento.

---

## 🔐 Integridade

O MPrime utiliza:

* Checkpoints automáticos
* Verificação de erro (Gerbicz)
* Recuperação automática

---

## ⚙️ Comportamento do sistema

Durante execução:

* CPU: uso intenso contínuo
* RAM: ~300–500 MB
* Disco: escrita periódica

---

## 🏁 Conclusão

Este diretório é o núcleo do projeto.

Se ele estiver seguro:

> Seu progresso está seguro.
