#!/usr/bin/env python3
"""Download pinned upstream input/fixture assets for the selected Harbor tasks."""
import argparse,hashlib,json,os,shutil,tarfile,tempfile,urllib.parse,urllib.request,zipfile
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]          # harbor-tasks/office
REPO_ROOT=ROOT.parents[1]                         # repository root
CACHE=ROOT/'.office-cache'
MANIFEST=REPO_ROOT/'selection'/'office_asset_manifest.json'
LAYER='548634e78059a7e63b09d17b60b7048400fd3389e025a11820c1a013ed095147'
ZIP_HASH='d56acf7c9d89be4bdf1f4f1281f4a03d91735f1858f6d6d0cfe0f9d562e3a94f'
ZIP_URL='https://drive.usercontent.google.com/download?id=1coEVsCZq-Xvj9p2TnhBFoFTsY-UoYGmG&export=download&confirm=t'

def sha(path):
 h=hashlib.sha256()
 with path.open('rb') as f:
  for block in iter(lambda:f.read(1024*1024),b''):h.update(block)
 return h.hexdigest()

def valid(path,expected):return path.is_file() and sha(path)==expected

def fetch(url,path,expected,headers=None):
 if valid(path,expected):return
 path.parent.mkdir(parents=True,exist_ok=True)
 fd,temp=tempfile.mkstemp(prefix='asset-',dir=str(path.parent));os.close(fd)
 try:
  req=urllib.request.Request(url,headers=headers or {'User-Agent':'office-task-materializer/1.0'})
  with urllib.request.urlopen(req,timeout=180) as response,open(temp,'wb') as out:shutil.copyfileobj(response,out,1024*1024)
  temp=Path(temp)
  if sha(temp)!=expected:raise RuntimeError('Checksum mismatch for '+url)
  temp.replace(path)
 finally:
  Path(temp).unlink(missing_ok=True)

def destination(rel):
 path=(ROOT/rel).resolve()
 if not path.is_relative_to(ROOT):raise ValueError('Unsafe asset target: '+rel)
 return path

def publish(source,target,expected):
 if valid(target,expected):return
 target.parent.mkdir(parents=True,exist_ok=True)
 if target.exists():raise FileExistsError('Existing asset differs; refusing to overwrite '+str(target))
 try:os.link(source,target)
 except OSError:shutil.copy2(source,target)
 if not valid(target,expected):raise RuntimeError('Invalid materialized file: '+str(target))

def owncloud_layer():
 path=CACHE/('ghcr-layer-'+LAYER+'.tar.gz')
 if valid(path,LAYER):return path
 scope=urllib.parse.urlencode({'scope':'repository:theagentcompany/servers-owncloud:pull'})
 with urllib.request.urlopen('https://ghcr.io/token?'+scope,timeout=60) as r:token=json.load(r)['token']
 url='https://ghcr.io/v2/theagentcompany/servers-owncloud/blobs/sha256:'+LAYER
 fetch(url,path,LAYER,{'Authorization':'Bearer '+token,'User-Agent':'office-task-materializer/1.0'})
 return path

def main():
 parser=argparse.ArgumentParser(description=__doc__)
 choice=parser.add_mutually_exclusive_group(required=True)
 choice.add_argument('--all',action='store_true',help='Prepare all 200 tasks')
 choice.add_argument('--task',metavar='GROUP/TASK',help='Prepare one task, e.g. spider2/spider2-local004')
 args=parser.parse_args();manifest=json.loads(MANIFEST.read_text(encoding='utf8'))
 prefix=(args.task.strip('/')+'/' if args.task else None)
 def selected(item):return prefix is None or item['target'].startswith(prefix)
 assets=[x for x in manifest['assets'] if selected(x)];sql=[x for x in manifest['sqlite'] if selected(x)]
 if prefix and not (assets or sql or (ROOT/args.task/'instruction.md').is_file()):parser.error('Task not found in manifest')
 CACHE.mkdir(parents=True,exist_ok=True)
 urls=[x for x in assets if x['kind']=='url'];cloud=[x for x in assets if x['kind']=='owncloud_image']
 for i,x in enumerate(urls,1):
  dest=destination(x['target']);cache=CACHE/'url'/x['sha256']
  if not valid(dest,x['sha256']):fetch(x['source'],cache,x['sha256']);publish(cache,dest,x['sha256'])
  if i%30==0:print(f'URL assets: {i}/{len(urls)}',flush=True)
 if cloud:
  wanted={}
  for x in cloud:wanted.setdefault(x['source'],[]).append(x)
  with tarfile.open(owncloud_layer(),'r:gz') as tf:
   for member in tf:
    if member.name not in wanted:continue
    if not member.isfile():raise ValueError('Unexpected ownCloud archive member: '+member.name)
    entries=wanted.pop(member.name);cache=CACHE/'owncloud'/entries[0]['sha256'];cache.parent.mkdir(parents=True,exist_ok=True)
    if not valid(cache,entries[0]['sha256']):
     fd,temp=tempfile.mkstemp(prefix='cloud-',dir=str(cache.parent));os.close(fd)
     try:
      with tf.extractfile(member) as stream,open(temp,'wb') as out:shutil.copyfileobj(stream,out)
      if sha(Path(temp))!=entries[0]['sha256']:raise RuntimeError('OwnCloud file checksum mismatch: '+member.name)
      Path(temp).replace(cache)
     finally:Path(temp).unlink(missing_ok=True)
    for x in entries:publish(cache,destination(x['target']),x['sha256'])
  if wanted:raise FileNotFoundError('Missing OwnCloud archive files: '+str(list(wanted)))
 if sql:
  archive=CACHE/'spider2-local_sqlite.zip';fetch(ZIP_URL,archive,ZIP_HASH)
  with zipfile.ZipFile(archive) as z:
   for x in sql:
    dest=destination(x['target']);cache=CACHE/'sqlite'/x['database'];cache.parent.mkdir(parents=True,exist_ok=True)
    if not valid(dest,x['sha256']):
     if not valid(cache,x['sha256']):
      with z.open(x['database']) as stream,cache.open('wb') as f:shutil.copyfileobj(stream,f)
      if not valid(cache,x['sha256']):raise RuntimeError('SQLite checksum mismatch: '+x['database'])
     publish(cache,dest,x['sha256'])
 print(f'Prepared {len(assets)} assets and {len(sql)} SQLite task inputs.')

if __name__=='__main__':main()
