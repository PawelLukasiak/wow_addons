import re,json,math,pickle,os
A='ac/'
ENT=dict(RFC=2230,WC=228,DM=78,SFK=145,BFD=257,STOCKS=101,GNOMER=324,RFK=244,SMGY=45,SMLIB=614,SMARM=612,SMCATH=610,RFD=442,ULDA=286,ZF=924,MARA=3133,ST=446,BRD=1466,LBRS=1468,UBRS=1468,DME=3183,DMW=3186,DMN=3189,SCHOLO=2567,STRAT=2216,MC=2886,BWL=3726,ZG=3928,AQ20=4008,AQ40=4010,KARA=4131,GRUUL=4535,MAG=4153,SSC=4416,TK=4470,HYJAL=4311,BT=4598,ZA=4738,SWP=4889,RAMPS=4150,BF=4152,SHH=4151,SP=4365,UB=4363,SV=4364,MT=4405,AC=4404,SETH=4406,SLABS=4407,OHB=4321,BM=4320,MECH=4469,BOT=4467,ARC=4468,MGT=4887)
def rows(f):
    for l in open(A+f,encoding='utf-8',errors='replace'):
        if l[0]=='(': yield l
def sp(l): return next(__import__('csv').reader([l.strip().rstrip(',;')[1:-1].replace("\\'","`")],quotechar="'"))
at={int(r[0]):r for r in map(sp,rows('areatrigger_teleport.sql'))}
if __name__!='__main__' and os.path.exists('d.pkl'):
    D=pickle.load(open('d.pkl','rb'))
else:
    maps={int(at[e][2]) for e in ENT.values()}
    names={}
    for l in rows('creature_template.sql'):
        m=re.match(r"\((\d+),(?:\d+,)+?'((?:[^'\\]|\\.)*)'",l)
        if m: names[int(m[1])]=m[2]
    paths={}
    for l in rows('creature_addon.sql'):
        r=l[1:].split(',',2)
        if r[1]!='0': paths[int(r[0])]=int(r[1])
    cr=[]
    for l in rows('creature.sql'):
        r=l[1:].split(',',21)
        if int(r[2]) in maps: cr.append((int(r[0]),int(r[1]),int(r[2]),float(r[8]),float(r[9]),float(r[10]),float(r[13]),int(r[17]),int(r[6]) if 0 else 0))
    need={paths[c[0]]for c in cr if c[0] in paths}
    wp={}
    for l in rows('waypoint_data.sql'):
        r=l[1:].split(',',6)
        if int(r[0]) in need: wp.setdefault(int(r[0]),[]).append((int(r[1]),float(r[2]),float(r[3]),float(r[4])))
    go=[]
    gn={}
    for l in rows('gameobject_template.sql'):
        m=re.match(r"\((\d+),(\d+),\d+,'((?:[^'\\]|\\.)*)'",l)
        if m: gn[int(m[1])]=(int(m[2]),m[3])
    for l in rows('gameobject.sql'):
        r=l[1:].split(',',12)
        if int(r[2]) in maps: go.append((int(r[1]),int(r[2]),float(r[7]),float(r[8]),float(r[9])))
    D=dict(names=names,paths=paths,cr=cr,wp={k:sorted(v) for k,v in wp.items()},go=go,gn=gn)
    pickle.dump(D,open('d.pkl','wb'))
inst=json.load(open('inst.json'))
