import json,sys
from pathlib import Path
sys.path.insert(0,'/tests')
import evaluator
cfg=json.loads(Path('/tests/config.json').read_text(encoding='utf8'))
if cfg['mode']=='upstream_grade_checkpoints':
    result=evaluator.grade_checkpoints()
    checks=[{'name':'checkpoint_'+str(i+1),'total':c.total,'result':c.result} for i,c in enumerate(result.checkpoints)]
else:
    checks=[]
    for name,total in cfg['checks']:
        value=getattr(evaluator,name)()
        value=int(value)
        if total>1 and isinstance(value,int) and name!='run_checkpoint_1':value*=total
        checks.append({'name':name,'total':total,'result':min(total,max(0,value))})
total=sum(c['total'] for c in checks);score=sum(c['result'] for c in checks)/total if total else 0
Path('/logs/verifier/breakdown.json').write_text(json.dumps(checks,indent=2))
Path('/logs/verifier/reward.txt').write_text(str(score))
