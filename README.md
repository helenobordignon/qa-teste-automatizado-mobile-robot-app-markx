# qa-teste-automatizado-mobile-robot-app-markx

Projeto de automação de testes mobile utilizando Robot Framework, Appium e integração com API Node.js para cadastro de tarefas no app MarkX.

## Sumário

- [Descrição](#descrição)
- [Instalação](#instalação)
- [Uso](#uso)
- [Estrutura do Projeto](#estrutura-do-projeto)
- [Testes](#testes)
- [Contribuição](#contribuição)
- [Autores](#autores)
- [Licença](#licença)
- [Status do Projeto](#status-do-projeto)

## Descrição

Este projeto automatiza testes de interface mobile para o aplicativo MarkX, focando no cadastro e validação de tarefas. Utiliza Robot Framework, Appium e uma API Node.js para manipulação dos dados de tarefas.

## Instalação

**Pré-requisitos:**
- Node.js (para API)
- Python 3.11+
- Appium 2.x
- Android Emulator configurado

**Passos:**

1. Clone o repositório:
   ```sh
   git clone https://gitlab.com/helenobordignon/qa-teste-automatizado-mobile-robot-app-markx.git
   cd qa-teste-automatizado-mobile-robot-app-markx
   ```

2. Instale as dependências da API (dentro da pasta `api`):
   ```sh
   cd api
   npm install
   ```

3. Inicie a API:
   ```sh
   npm start
   ```

4. Instale as dependências do Robot Framework:
   ```sh
   pip install -r requirements.txt
   ```

5. Inicie o Appium:
   ```sh
   appium
   ```

6. Execute os testes:
   ```sh
   robot -d resultados testes/
   ```

## Uso

Os testes estão na pasta `tests/` e os resultados serão salvos na pasta `results/`. O arquivo de configuração do Appium está em `config/appium_config.json`.

## Estrutura do Projeto

```
.
├── api
│   ├── node_modules
│   ├── package.json
│   ├── package-lock.json
│   └── server.js
├── resources
│   └── screens
├── results
├── tests
└── README.md
```

## Testes

Os testes são escritos em Robot Framework e estão localizados na pasta `tests`. Recursos como palavras-chave e variáveis estão em `resources/screens`.

## Contribuição

Contribuições são bem-vindas! Por favor, siga estas etapas:

1. Faça um fork deste repositório.
2. Crie uma nova branch: `git checkout -b minha-contribuicao`
3. Faça suas alterações e commit: `git commit -m 'Minha contribuição'`
4. Envie para o repositório remoto: `git push origin minha-contribuicao`
5. Abra um Pull Request

## Autores

- **Heleno Bordignon** - *QA Automation* - [helenobordignon](https://gitlab.com/helenobordignon)

## Licença

Este projeto está licenciado sob a Licença MIT - veja o arquivo [LICENSE](LICENSE) para detalhes.

## Status do Projeto

O desenvolvimento deste projeto está **ativo**. Sinta-se à vontade para contribuir ou sugerir melhorias.