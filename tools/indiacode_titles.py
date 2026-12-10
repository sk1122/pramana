import json,glob,re
for f in glob.glob('build/indiacode/*.json'):
    d=json.load(open(f)); s=d['id']
    m=re.match(r'(.*)-(\d{4})$',s)
    t=(m.group(1) if m else s).replace('-',' ')
    t=' '.join(w if w in('of','and','the','for','in','to','on','by') and i else w.capitalize() for i,w in enumerate(t.split()))
    d['act']=t+(', '+m.group(2) if m else '')
    json.dump(d,open(f,'w'),ensure_ascii=False,indent=1)
