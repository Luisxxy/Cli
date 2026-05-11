# Agenda de Contatos CLI - Elixir

Este projeto é uma aplicação de linha de comando (CLI) desenvolvida em Elixir para o gerenciamento de contatos. O projeto foi construído seguindo os princípios da programação funcional para a disciplina de Programação Funcional da Unifor (Prof. Bruno Lopes).

## 🚀 Como Executar

### 1. Instalação de dependências
No terminal, dentro da pasta do projeto, execute:
```bash
mix deps.get

---------------
2. Gerar o executável
Para criar o binário da aplicação (escript):

mix escript.build
---------------

3. Iniciar a aplicação

No Windows: .\cli

No Linux/Mac: ./cli

Ou via Mix: mix run -e "AgendaCli.main([])"

-----------------
🛠️ Comandos Disponíveis
Abaixo estão os exemplos de como utilizar cada funcionalidade dentro do loop interativo da aplicação:

1. Adicionar Contato (add)
Cria um novo contato. O ID é gerado automaticamente.

Comando: add --nome "Seu Nome" --empresa "Sua Empresa" --telefone "85999999999" --email "seu@email.com"

2. Listar Contatos (list)
Exibe todos os contatos salvos no sistema.

Comando: list

3. Buscar Contatos (search)
Busca parcial e ignorando maiúsculas/minúsculas.

Por nome: search --nome luis

Por telefone: search --telefone 85

Por e-mail: search --email gmail

4. Editar Contato (edit)
Atualiza campos específicos de um contato existente pelo ID.

Comando: edit <ID_DO_CONTATO> --telefone "85888888888"

5. Exibir Detalhes (show)
Mostra todos os detalhes de um contato específico.

Comando: show <ID_DO_CONTATO>

6. Remover Contato (del)
Exclui um contato da agenda.

Comando: del <ID_DO_CONTATO>

7. Sair (exit)
Encerra a aplicação.

Comando: exit
---------------------------
📂 Persistência e Estrutura
Banco de Dados: Os dados são salvos no arquivo contacts.json.

Módulos: * AgendaCli: Ponto de entrada e loop interativo (Recursão de Cauda).

AgendaCli.Contacts: Lógica de manipulação de dados (Funções Puras).

AgendaCli.Store: Gerenciamento do arquivo JSON (Persistência).