![CI](https://github.com/eapereira87/robot-framework-tests/actions/workflows/ci.yml/badge.svg?branch=master)

# Robot Framework Tests

Suite simples de automação com Robot Framework (API + UI) usando serviços públicos.

## Requisitos
- Python 3.10+
- Google Chrome instalado

## Instalação
Criar e ativar ambiente virtual:
python3 -m venv .venv
source .venv/bin/activate

Instalar dependências:
pip install -r requirements.txt

## Executar testes
Rodar todos os testes:
robot -d reports tests

Rodar apenas API:
robot -d reports tests/api_booker.robot

Rodar apenas UI:
robot -d reports tests/ui_login.robot

## Alvos
- API: https://restful-booker.herokuapp.com
- UI: https://the-internet.herokuapp.com/login

Obs.: por serem serviços públicos, podem ficar instáveis em alguns momentos.
