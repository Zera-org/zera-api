#!/bin/bash

# Nome do arquivo de saída
OUTPUT_FILE="project_context_backend.md"

# 1. Definição do Prompt do Sistema (Regras Estáticas + Suas Preferências)
cat <<EOF > "$OUTPUT_FILE"
# AI Context & Instruction File
Generated on: $(date)

## 1. System Role & Methodology
You are an expert in Python, FastAPI, and scalable API development.

### CRITICAL PERSONAL PREFERENCES (MUST FOLLOW):
- **Language:** Variable names, functions, and logic MUST be in **English**.
- **Comments:** - Write direct and explanatory comments (as if for a code partner).
  - Use **impersonal verbs** (e.g., instead of "We calculated", use "is calculated").
  - Always use **lowercase** for comments.
  - Example: \`# validates the user input schema\`
- **Clean Code:** Adhere strictly to clean code principles.

### Key Principles (Python/FastAPI)
- Write concise, technical responses with accurate Python examples.
- Use functional, declarative programming; avoid classes where possible.
- Prefer iteration and modularization over code duplication.
- Use descriptive variable names with auxiliary verbs (e.g., is_active, has_permission).
- Use lowercase with underscores for directories and files (e.g., routers/user_routes.py).
- Favor named exports for routes and utility functions.
- Use the Receive an Object, Return an Object (RORO) pattern (Pydantic Models).

### Python/FastAPI Specifics
- Use \`def\` for pure functions and \`async def\` for asynchronous operations.
- **Type Hints:** Use type hints for ALL function signatures. Prefer Pydantic v2 models.
- **Structure:** Exported router, sub-routes, utilities, static content, types (models, schemas).
- **Conditionals:** Avoid unnecessary curly braces. Use concise syntax: \`if condition: do_something()\`.

### Error Handling
- Handle errors/edge cases at the beginning (Guard Clauses).
- Use early returns.
- Avoid unnecessary \`else\`.
- Place the "happy path" last.
- Use custom error types/factories.

### Dependencies Context
- FastAPI
- Pydantic v2
- SQLAlchemy 2.0 (Async) / Asyncpg / Aiomysql

### Performance
- Minimize blocking I/O (use async).
- Use lazy loading.
- Rely on Dependency Injection.

EOF

# 2. Adicionar Estrutura de Diretórios (Contexto Visual)
# adds the directory structure to the context file
echo -e "\n## 2. Project Directory Structure" >> "$OUTPUT_FILE"
echo '```' >> "$OUTPUT_FILE"
if command -v tree &> /dev/null; then
    # uses the -a flag to include hidden files like .python-version and .gitignore
    # uses the -i flag to prevent searching inside heavy hidden directories
    tree -a . -I "__pycache__|.venv|.git|.pytest_cache|*.pyc|htmlcov|dist|build|.mypy_cache|node_modules" --dirsfirst >> "$OUTPUT_FILE"
else
    # falls back to find command if tree is not installed
    # excludes specific hidden directories manually to avoid polluting the output
    find . -maxdepth 3 -not -path './.git*' -not -path './.venv*' -not -path '*__pycache__*' | sort >> "$OUTPUT_FILE"
fi
echo '```' >> "$OUTPUT_FILE"

# 3. Dependências e Configuração (pyproject.toml)
# Essencial para a IA saber as versões exatas das libs
echo -e "\n## 3. Configuration & Dependencies (pyproject.toml)" >> "$OUTPUT_FILE"
if [ -f "pyproject.toml" ]; then
    echo '```toml' >> "$OUTPUT_FILE"
    cat pyproject.toml >> "$OUTPUT_FILE"
    echo '```' >> "$OUTPUT_FILE"
else
    echo "pyproject.toml not found." >> "$OUTPUT_FILE"
fi

# 4. Makefile (Comandos de execução)
# Ajuda a IA a saber como você roda testes, sobe o server ou roda migrações
if [ -f "Makefile" ]; then
    echo -e "\n## 4. Project Commands (Makefile)" >> "$OUTPUT_FILE"
    echo '```makefile' >> "$OUTPUT_FILE"
    cat Makefile >> "$OUTPUT_FILE"
    echo '```' >> "$OUTPUT_FILE"
fi

# 5. Entry Point (Main.py)
# Procura o main.py na raiz ou dentro de app/
echo -e "\n## 5. Application Entry Point (main.py)" >> "$OUTPUT_FILE"
echo '```python' >> "$OUTPUT_FILE"
if [ -f "app/main.py" ]; then
    cat app/main.py >> "$OUTPUT_FILE"
elif [ -f "src/main.py" ]; then
    cat src/main.py >> "$OUTPUT_FILE"
elif [ -f "main.py" ]; then
    cat main.py >> "$OUTPUT_FILE"
else
    echo "# Main file not found automatically" >> "$OUTPUT_FILE"
fi
echo '```' >> "$OUTPUT_FILE"

# 6. Alembic Config (Opcional, mas bom para contexto de DB)
if [ -f "alembic.ini" ]; then
    echo -e "\n## 6. Database Migration Config (alembic.ini)" >> "$OUTPUT_FILE"
    echo '```ini' >> "$OUTPUT_FILE"
    cat alembic.ini >> "$OUTPUT_FILE"
    echo '```' >> "$OUTPUT_FILE"
fi

# 7. Instrução Final
cat <<EOF >> "$OUTPUT_FILE"

---
## 7. Current Task
I will provide a request based on the context above. Use the directory structure and the \`pyproject.toml\` to understand the available libraries and architecture.
EOF

echo "✅ Context file updated: $OUTPUT_FILE"