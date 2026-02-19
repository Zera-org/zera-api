# Zera-API

API Rest para o projeto ZERA

## Instruções de inicialização

> Para esse tutorial, você precisa ter instalado o Python 3.13.7 e o Poetry em sua máquina

Clone o repositório

```bash
git clone git@github.com:Zera-org/zera-api.git
```

Inicialize as variaveis de ambiente

```bash
poetry env activate
```

Instale as dependencias

```bash
poetry install
```

Para iniciar a API, execute:

```bash
uvicorn src.main:app --port 8000 --reload
```

e acesse `http://127.0.0.1:8000`
