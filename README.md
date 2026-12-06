# Sistematização — Sistemas de Banco de Dados (UniCEUB)

* **Disciplina:** Sistemas de Banco de Dados
* **Professor:** Prof. Dr. Everson Reis
* **Aluno:** Leandro Macedo Guedes
* **Data:** 01/12/2026

---

## Estrutura do Repositório

* `01_projeto_contratos_xpto.sql`: Criação do banco `CONTRATOS_XPTO`, tabelas, chaves primárias/estrangeiras, inserções iniciais (DML), trigger de validação de fornecedor, stored procedure de atualização de boletos vencidos e views gerenciais.
* `02_consultas_northwind.sql`: Consultas SQL (DQL) respondendo às 10 questões propostas sobre o banco de dados `Northwind`.
* `prints/`: Evidências de execução e tela de configuração do backup FULL.

---

## Terceira Parte: Backup de Banco de Dados

### 1) Tipos de backup existentes no SQL Server e suas finalidades

* **Backup Completo (Full):** Copia integralmente todo o banco de dados (dados e a porção do log de transações necessária para recuperá-lo). Serve como ponto de partida obrigatório para qualquer estratégia de restauração.
* **Backup Diferencial (Differential):** Copia apenas as páginas/extensões de dados que sofreram alteração desde o último backup **Full**. Reduz o tempo de backup e acelera a restauração, pois exige apenas o último backup Full mais o último Diferencial.
* **Backup de Log de Transações (Transaction Log):** Registra todas as transações executadas desde o último backup de log (ou Full). Permite restaurar o banco para um ponto exato no tempo (*point-in-time recovery*) e exige que o modelo de recuperação do banco esteja configurado como `FULL` ou `BULK_LOGGED`.

### 2 e 3) Procedimento de Backup FULL (`Northwind`)
1. No SQL Server Management Studio (SSMS), acessar **Bancos de Dados** > clicar com o botão direito em **Northwind** > **Tarefas** > **Fazer Backup...**.
2. Configurar **Tipo de backup** como **Completo (Full)** e definir o destino local (`Northwind.bak`).
3. Capturar a tela com as configurações disponíveis antes de confirmar a execução (imagem salva na pasta `prints/`).