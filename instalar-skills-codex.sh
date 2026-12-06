#!/usr/bin/env bash
# Instala, em escopo de USUARIO (~/.agents/skills), as skills revisadas em 2026-12-06.
# Cada fonte esta fixada no commit que foi auditado. Nao altera nenhum projeto.
# Uso: bash instalar-skills-codex.sh [--com-agent-browser-cli]
set -euo pipefail
SKILLS_CLI="skills@1.10.1"   # github.com/vercel-labs/skills
G=https://github.com

add() {  # add <url> [nome-da-skill|'*']
  local url="$1" sel="${2:-}"
  if [[ -n "$sel" && "$sel" != "*" && -f "$HOME/.agents/skills/$sel/SKILL.md" ]]; then
    echo "= $sel ja instalada, pulando (evita duplicata)"; return; fi
  echo "+ $url ${sel}"
  if [[ -n "$sel" ]]; then npx -y "$SKILLS_CLI" add "$url" -s "$sel" -g -a codex -y
  else npx -y "$SKILLS_CLI" add "$url" -g -a codex -y; fi
}

# 1. Superpowers (15 skills, inclui test-driven-development = item 8 "TDD")
add "$G/obra/superpowers/tree/22f0b463e7a5e579904dd6211a520321035526f7/skills" '*'
# 2-3. Anthropic
add "$G/anthropics/skills/tree/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/frontend-design" frontend-design
add "$G/anthropics/skills/tree/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/webapp-testing" webapp-testing
# 4. Vercel React Best Practices
add "$G/vercel-labs/agent-skills/tree/5a37a6329fbad3666c3207392a6a7c0110e92efb/skills/react-best-practices" vercel-react-best-practices
# 5 e 9. Matt Pocock
add "$G/mattpocock/skills/tree/3e16bfae7f8810fc16e49adce5e7fe0773c79762/skills/productivity/grill-me" grill-me
add "$G/mattpocock/skills/tree/3e16bfae7f8810fc16e49adce5e7fe0773c79762/skills/engineering/improve-codebase-architecture" improve-codebase-architecture
# 6. Find Skills
add "$G/vercel-labs/skills/tree/71e158fd4abf3aa2f1c9d51d06e83d74a1cfa862/skills/find-skills" find-skills
# 7. Agent Browser (repositorio oficial: vercel-labs/agent-browser)
add "$G/vercel-labs/agent-browser/tree/f5457eab66a1f086deb6a0052bad0df7003a9b96/skills/agent-browser" agent-browser
# 11. Prospectar Empresas Locais
add "$G/elisamarribeiro11-alt/prospectar-empresas-locais/tree/81784d1fa3e44c19b192ae14d1db20384964af59/.agents/skills/prospectar-empresas-locais" prospectar-empresas-locais
# 10. skill-creator (openai/codex): NAO instalado de proposito. O Codex ja o embute como
#     skill de sistema em ~/.codex/skills/.system/skill-creator (copia identica).

if [[ "${1:-}" == "--com-agent-browser-cli" ]]; then
  npm i -g agent-browser@0.45.0 && agent-browser install   # baixa o Chrome for Testing
fi
echo "Pronto. Verifique com: node verificar-skills-codex.mjs"
