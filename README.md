# Zera API

Uma plataforma prática e divertida de journaling para jogos e memórias. Construída com FastAPI, Pydantic v2 e gerenciada com Poetry.

## 1. **Instalação**

### Pré-requisitos

A aplicação exige o **Python 3.13.7** ou superior.

#### Configurando o Python com Pyenv

Se o seu sistema operacional utiliza uma versão mais antiga do Python por padrão, é altamente recomendado o uso do Pyenv para gerenciar um ambiente isolado e evitar conflitos no sistema. Se a versão 3.13.7 não estiver disponível, a instalação é feita via pyenv:

```bash
# é instalada a versão necessária do python
pyenv install 3.13.7

# é definida a versão local do python para o diretório
pyenv local 3.13.7
```

### Instalação

O projeto utiliza o Poetry para o gerenciamento de dependências e um Makefile para simplificar as tarefas. Para configurar o ambiente e instalar todas as dependências, é executado no terminal:

```bash
# é configurado o poetry para usar a versão exata do python (caso você tenha mais de uma)
poetry env use 3.13.7

# são instaladas as dependências do projeto
poetry install
```

## 2. **Uso**

### Ativando o Ambiente

Caso seja necessário ativar o ambiente virtual manualmente na sessão atual do terminal:

```bash
# é ativado o ambiente virtual
make env
```

*(Dica: como o comando `make env` roda em uma subcamada do sistema, para manter o seu terminal ativado no dia a dia, pode ser mais prático rodar `source .venv/bin/activate` diretamente).*

### Executando a Aplicação

Para iniciar o servidor de desenvolvimento local com live-reload:

```bash
# é iniciado o servidor da api
make run
```

A API estará acessível em `http://127.0.0.1:8000`.

### Qualidade de Código e Linting

O projeto aplica tipagem e formatação estritas. Para verificar a qualidade do código em todos os arquivos manualmente (é interessante rodar sempre que for commitar):

```bash
# são executados os verificadores de qualidade de código
make lint
```
