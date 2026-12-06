# Skills para o Codex: instalação verificada (2026-12-06)

## Arquivos
- `instalar-skills-codex.sh`: instala as skills em `~/.agents/skills`, o escopo de usuário que o Codex lê (`codex-rs/ext/skills/src/host_roots.rs`). Cada fonte está fixada no commit auditado. O script pula skills já instaladas e não altera nenhum projeto.
- `verificar-skills-codex.mjs`: pergunta ao próprio Codex (`codex app-server`, método `skills/list`) quais skills ele carrega. Retorna código diferente de zero se faltar alguma skill, houver erro de carga ou houver duplicata.

## Na sua máquina (Codex CLI ou app)
```bash
bash instalar-skills-codex.sh --com-agent-browser-cli   # a opção instala a CLI do agent-browser e o Chrome
node verificar-skills-codex.mjs                         # precisa do `codex` no PATH
```
Depois, reinicie o Codex.

## Codex Cloud
A pasta `~/.agents/skills` da sua máquina **não** é sincronizada com o Codex Cloud. Há duas opções:
1. **Setup script do ambiente** (Codex Cloud, configuração do ambiente): cole o conteúdo de `instalar-skills-codex.sh`. O script roda antes de cada tarefa e reinstala as skills no container. Isso não foi testado no Codex Cloud real.
2. **Escopo de repositório**: copie as pastas desejadas para `.agents/skills/` dentro do repositório. O Codex as carrega como escopo `repo`. Essa opção altera o projeto, então só faça se quiser.

## Observações
- **TDD**: atendido pela skill `test-driven-development` do Superpowers. A alternativa `mattpocock/skills` (skill `tdd`) não foi instalada, para não haver duas skills de TDD concorrendo.
- **skill-creator** (openai/codex): já vem embutido no Codex como skill de sistema, idêntica à do repositório. Instalar outra cópia criaria uma duplicata.
- **agent-browser**: a skill só indica a CLI. É preciso instalar `npm i -g agent-browser && agent-browser install`.
- **webapp-testing**: requer `pip install playwright` e um Chromium (`playwright install chromium`).
- **find-skills**: usa `npx skills find`, que consulta skills.sh. Esse site precisa estar liberado na rede.
- **prospectar-empresas-locais**: repositório de terceiros revisado. Contém só texto (instruções, referências, ícone SVG) e nenhum script.
