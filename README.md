# Skills para o Codex: instalação verificada (2026-12-06)

Total: 55 skills de usuário + 6 de sistema do Codex = 61. Todas carregadas pelo Codex 0.174.0, com zero erros e zero duplicatas.

## Arquivos
- `instalar-skills-codex.sh`: instala as skills em `~/.agents/skills`, o escopo de usuário que o Codex lê (`codex-rs/ext/skills/src/host_roots.rs`). Cada fonte está fixada no commit auditado. O script pula skills já instaladas e não altera nenhum projeto.
- `verificar-skills-codex.mjs`: pergunta ao próprio Codex (`codex app-server`, método `skills/list`) quais skills ele carrega. Retorna código diferente de zero se faltar alguma skill, houver erro de carga ou houver duplicata.

## Na sua máquina (Codex CLI ou app)
```bash
bash instalar-skills-codex.sh --com-agent-browser-cli --orcamento-skills
# --com-agent-browser-cli: instala a CLI do agent-browser e o Chrome
# --orcamento-skills: põe [skills] max_context_tokens = 8000 no ~/.codex/config.toml
node verificar-skills-codex.mjs                         # precisa do `codex` no PATH
```
Depois, reinicie o Codex.

## Codex Cloud
A pasta `~/.agents/skills` da sua máquina **não** é sincronizada com o Codex Cloud. Há duas opções:
1. **Setup script do ambiente** (Codex Cloud, configuração do ambiente): cole o conteúdo de `instalar-skills-codex.sh`. O script roda antes de cada tarefa e reinstala as skills no container. Isso não foi testado no Codex Cloud real.
2. **Escopo de repositório**: copie as pastas desejadas para `.agents/skills/` dentro do repositório. O Codex as carrega como escopo `repo`. Essa opção altera o projeto, então só faça se quiser.

## Observações
- **Dependências entre skills**: `grill-me` só chama a `grilling`, e `improve-codebase-architecture` chama `codebase-design`, `domain-modeling` e `grilling`. Por isso as quatro estão instaladas. Na primeira vez em cada projeto, `to-spec` e `to-tickets` pedem para rodar `$setup-matt-pocock-skills`.
- **TDD**: atendido pela skill `test-driven-development` do Superpowers. A alternativa `mattpocock/skills` (skill `tdd`) não foi instalada, para não haver duas skills de TDD concorrendo.
- **skill-creator** (openai/codex): já vem embutido no Codex como skill de sistema, idêntica à do repositório. Instalar outra cópia criaria uma duplicata.
- **agent-browser**: a skill só indica a CLI. É preciso instalar `npm i -g agent-browser && agent-browser install`.
- **webapp-testing**: requer `pip install playwright` e um Chromium (`playwright install chromium`).
- **find-skills**: usa `npx skills find`, que consulta skills.sh. Esse site precisa estar liberado na rede.
- **prospectar-empresas-locais**: repositório de terceiros revisado. Contém só texto (instruções, referências, ícone SVG) e nenhum script.

## Lote 2: seleção enxuta dos "30 plugins" (só skills, sem hooks nem MCP)
Com 57 skills, a lista ocupa cerca de 5.800 tokens. O padrão do Codex é 2% da janela de contexto (5.440 tokens numa janela de 272k), então sem `--orcamento-skills` as descrições ficam um pouco encurtadas. Nenhuma skill some da lista.

| Item do post | Instalado | Repositório |
|---|---|---|
| Matt Pocock Skills | to-spec, to-tickets (além de grill-me e improve-codebase-architecture) + dependências: grilling, codebase-design, domain-modeling, setup-matt-pocock-skills | mattpocock/skills |
| Superpowers | já estava (15 skills) | obra/superpowers |
| Ponytail | ponytail (sem o hook de ativação automática; use `$ponytail`) | DietrichGebert/ponytail |
| UI UX Pro Max | ui-ux-pro-max | nextlevelbuilder/ui-ux-pro-max-skill |
| Taste | design-taste-frontend | Leonxlnx/taste-skill |
| Impeccable | impeccable (sem o hook de design) | pbakaus/impeccable |
| Archify | archify | tt-a1i/archify |
| Diagram Design | diagram-design | cathrynlavery/diagram-design |
| Graphify | graphify (no primeiro uso instala o pacote Python `graphifyy`; sem hooks/MCP) | safishamsi/graphify |
| Agent Reach | agent-reach (requer a CLI `agent-reach`; é só leitura) | Panniantong/Agent-Reach |
| Headroom | headroom (guia de uso da biblioteca) | chopratejas/headroom |
| Last 30 Days | last30days (fontes pagas exigem chaves de API; cookies do navegador só com consentimento explícito) | mvanhorn/last30days-skill |
| Skills by Anthropic | docx, xlsx, pptx, pdf | anthropics/skills |
| HyperFrames | hyperframes, hyperframes-cli (usam `npx hyperframes`) | heygen-com/hyperframes |
| PPT Master | ppt-master (precisa de Python) | hugohe3/ppt-master |
| Humanizer | humanizer (o Codex mostra como `humanizer:humanizer`) | blader/humanizer |
| Marketing Skills | copywriting, copy-editing, seo-audit, ai-seo | coreyhaines31/marketingskills |
| ECC | security-review | affaan-m/everything-claude-code |
| Karpathy Skills | karpathy-guidelines | forrestchang/andrej-karpathy-skills |
| Caveman | caveman | JuliusBrussee/caveman |
| I Have ADHD | i-have-adhd | ayghri/i-have-adhd |

### Não instalados, e por quê
| Item | Motivo | Como instalar, se quiser |
|---|---|---|
| GStack (73 skills) | Precisa de build próprio (bun, binários); grande demais | `git clone https://github.com/garrytan/gstack && ./setup --host codex` |
| BMAD Method (57 skills) | É centrado em projeto (cria `_bmad/` no repositório) | `codex plugin marketplace add bmad-code-org/bmad-plugins` |
| GSD | Não traz skills prontas; o instalador próprio adiciona hooks | `npx get-shit-done-cc` (revise antes) |
| Understand Anything | A skill exige a pasta do plugin compilada (pnpm) | script `install.sh codex` do repositório (revise antes) |
| REA | É um servidor MCP de engenharia reversa (você optou por não incluir MCP) | `codex plugin marketplace add morluto/rea` |
| Claude-Mem | A memória depende de serviço em segundo plano + MCP | `codex plugin marketplace add thedotmack/claude-mem` |
| Career Ops | É um projeto/app (CV, portais, rastreador), não uma skill avulsa | clone o repositório e use-o como projeto |
| OpenMontage (92 skills) | É um projeto/app de produção de vídeo | clone o repositório e use-o como projeto |
| Agent Skills | `agentskills/agentskills` é a especificação do formato, não uma skill; o `skill-creator` do Codex já cobre isso | — |
| ECC (resto, ~1.088 skills) | Pacote enorme, com hooks e MCP | `codex plugin marketplace add affaan-m/everything-claude-code` |
