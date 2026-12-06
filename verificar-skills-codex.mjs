// Pergunta ao proprio Codex (app-server, metodo skills/list) quais skills ele carrega.
// Uso: node verificar-skills-codex.mjs [caminho-do-binario-codex]
import {spawn} from 'node:child_process';
const want=['agent-browser','brainstorming','diagnosing-superpowers','dispatching-parallel-agents','executing-plans','find-skills','finishing-a-development-branch','frontend-design','grill-me','improve-codebase-architecture','prospectar-empresas-locais','receiving-code-review','requesting-code-review','skill-creator','subagent-driven-development','systematic-debugging','test-driven-development','using-git-worktrees','using-superpowers','vercel-react-best-practices','verification-before-completion','webapp-testing','writing-plans','writing-skills'];
const p=spawn(process.argv[2]||'codex',['app-server'],{stdio:['pipe','pipe','ignore']});
const send=o=>p.stdin.write(JSON.stringify(o)+'\n'); let buf='';
p.stdout.on('data',d=>{buf+=d;let i;while((i=buf.indexOf('\n'))>=0){const m=JSON.parse(buf.slice(0,i));buf=buf.slice(i+1);
  if(m.id===1){send({method:'initialized'});send({id:2,method:'skills/list',params:{cwds:[process.cwd()],forceReload:true}});}
  else if(m.id===2){const d=m.result.data[0];const got=new Map(d.skills.map(s=>[s.name,s]));let fail=0;
    for(const n of want){const s=got.get(n);if(!s)fail++;console.log(`${s?'OK  ':'FALTA'} ${n.padEnd(32)} ${s?s.scope+' '+s.path:''}`);}
    const dup=d.skills.map(s=>s.name).filter((n,i,a)=>a.indexOf(n)!==i);
    console.log('erros de carga:',JSON.stringify(d.errors),'| duplicadas:',dup.join(',')||'nenhuma');
    p.kill();process.exit(fail||d.errors.length||dup.length?1:0);}}});
send({id:1,method:'initialize',params:{clientInfo:{name:'verificar-skills',version:'1'}}});
setTimeout(()=>{console.error('timeout');p.kill();process.exit(2)},60000);
