# Dashboard Manufatura Digital — STEAM EP-3

Dashboard web em Python (Flask), HTML e CSS, conectado ao MySQL.

## 1. Pré-requisitos
- Python 3.10 ou superior
- MySQL Server em execução
- Banco `manufatura_digital` e tabela `mapeamento_hardware` criados e preenchidos com seu script SQL

## 2. Instalação
Abra o terminal nesta pasta e execute:

```bash
python -m venv venv
```

Windows PowerShell:
```powershell
.\venv\Scripts\Activate.ps1
```

Instale as dependências:
```bash
pip install -r requirements.txt
```

## 3. Configurar o MySQL
No arquivo `app.py`, os valores padrão são:
- Host: `localhost`
- Porta: `3306`
- Usuário: `root`
- Senha: vazia
- Banco: `manufatura_digital`

Se sua senha do MySQL for diferente, configure as variáveis de ambiente antes de iniciar.

Windows PowerShell:
```powershell
$env:DB_HOST="localhost"
$env:DB_PORT="3306"
$env:DB_USER="root"
$env:DB_PASSWORD="SUA_SENHA"
$env:DB_NAME="manufatura_digital"
```

## 4. Executar
```bash
python app.py
```

Abra no navegador:
http://127.0.0.1:5000

## O que o dashboard mostra
- Total de conexões, módulos, subsistemas e registros marcados como `vago`
- Gráfico de distribuição por módulo
- Tabela com todos os campos da tabela MySQL
- Pesquisa por texto e filtro por módulo

## Observações
- O dashboard consulta o banco em tempo real a cada carregamento da página.
- O gráfico usa Chart.js via CDN, então precisa de conexão com a internet para carregar.
- O app está configurado para desenvolvimento local. Para publicar na internet, use um servidor WSGI, HTTPS e controles de acesso apropriados.
- O campo `numero_pino` mantém os números da coluna PINO da planilha, conforme o script SQL fornecido.
