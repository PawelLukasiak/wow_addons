import numpy as np, sys, re, math, json
from scipy.spatial import cKDTree
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import dijkstra, minimum_spanning_tree
from load import *
# bosses summoned by scripts / events: where they appear (AzerothCore scripts and event objects)
FIX={('WC','mutanus'):(115,240,-94),('BFD','aquanis'):(-782,-64,-45),('SMGY','horseman'):(1776,1349,18),('GNOMER','grubbis'):(-515,-139,-152),
('RFD','tutenkash'):(2520,857,48),('RFD','plaguemaw'):(2582,943,55),('ZF','gahzrilla'):(1651,1172,11),('ZF','nekrum'):(1880,1230,10),('ST','avatar'):(-467,276,-91),
('BRD','ringoflaw'):(597,-189,-54),('LBRS','urok'):(-14,-396,49),('UBRS','solakar'):(76,-335,92),('SCHOLO','kirtonos'):(325,94,102),('STRAT','ramstein'):(4000,-3390,119),
('MC','majordomo'):(759.5,-1173.4,-119),('MC','ragnaros'):(838,-831,-232),('ZG','edge'):(-11901,-1906,65),('ZG','gahzranka'):(-11688,-1724,8),('ZG','arlokk'):(-11540,-1628,41),
('AQ40','ouro'):(-9173,2107,-65),('MT','yor'):(-236,-13,17),('OHB','drake'):(2172.8,149.5,88),('OHB','skarloc'):(1995.8,277.5,66.6),('OHB','epoch'):(2634,672,54.5),
('SETH','anzu'):(-87,288,26),('BM','deja'):(-2025,7120,23),('BM','temporus'):(-2025,7120,23),('BM','aeonus'):(-2025,7120,23),('ARC','skyriss'):(446,-169,44),
('KARA','opera'):(-10894,-1755,91),('SSC','lurker'):(40,-417,-22),('HYJAL','winterchill'):(5084,-1789,1323),('HYJAL','anetheron'):(5084,-1789,1323),('HYJAL','kazrogal'):(5451,-2724,1486),('HYJAL','azgalor'):(5451,-2724,1486),
('SWP','felmyst'):(1464,612,22),('SWP','kiljaeden'):(1698,628,28)}
WINGS=[('SMGY','SMLIB','SMARM','SMCATH'),('DME','DMW','DMN'),('LBRS','UBRS')]
SKIP=re.compile(r'Trigger|Bunny|Invis|Stalker|Target|Spawner|Dummy|Beam|Focus|Controller|Generic|\[DND\]|Channel|Visual|World ',re.I)
ZW=2.2
I={i['key']:i for i in inst}
FIXES=json.load(open('fix.json'))
def entry(k):
    e=at[ENT[k]]; return int(e[2]),np.array([float(e[3]),float(e[4]),float(e[5])]),float(e[6])
def points(k):
    m,e,o=entry(k); pts=[e]; ids=[0]; links=[]
    for c in D['cr']:
        if c[2]!=m: continue
        n=D['names'].get(c[1],'')
        boss=any(c[1] in b['npc'] for b in I[k]['bosses'])
        if SKIP.search(n) and not boss: continue
        pts.append(c[3:6]); ids.append(c[1])
        w=D['wp'].get(D['paths'].get(c[0]))
        if w:
            prev=None
            for q in w:
                pts.append(q[1:]); ids.append(0)
                if prev is not None: links.append((prev,len(pts)-1))
                prev=len(pts)-1
    for g in D['go']:
        if g[1]==m and D['gn'].get(g[0],(9,''))[0] in (0,1,3,10): pts.append(g[2:5]); ids.append(-g[0])
    return np.array(pts,float),ids,links,o
def bosspos(k,P,ids):
    out={}
    for b in I[k]['bosses']:
        if (k,b['key']) in FIX: out[b['key']]=np.array(FIX[(k,b['key'])],float); continue
        for n in b['npc']:
            w=[j for j,x in enumerate(ids) if x==n]
            if w: out[b['key']]=P[w[0]]; break
    return out
def build(k):
    P,ids,links,o=points(k); B=bosspos(k,P,ids)
    keys=[b['key'] for b in sorted(I[k]['bosses'],key=lambda b:b['ord'])]
    base=len(P); P=np.vstack([P]+[B[x][None] for x in keys]); bi={x:base+j for j,x in enumerate(keys)}
    Q=P*[1,1,ZW]; n=len(P)
    t=cKDTree(Q); r,c,v=[],[],[]
    d,j=t.query(Q,k=min(14,n))
    for a in range(n):
        for dd,b in zip(d[a],j[a]):
            if a!=b and np.isfinite(dd): r.append(a);c.append(int(b));v.append(max(dd,.5)**2.4)
    for a,b in links: r.append(a);c.append(b);v.append(max(np.linalg.norm(Q[a]-Q[b]),.5)**1.3)
    fx=FIXES.get(k,{})
    def cross(a,b):
        p,q=P[a][:2],P[b][:2]
        for u,w in fx.get('cut',[]):
            u,w=np.array(u),np.array(w)
            o_=lambda A,B,C:(B[0]-A[0])*(C[1]-A[1])-(B[1]-A[1])*(C[0]-A[0])
            if o_(p,q,u)*o_(p,q,w)<0 and o_(u,w,p)*o_(u,w,q)<0: return True
        return False
    ok=[z for z in range(len(r)) if not cross(r[z],c[z])]
    r,c,v=[r[z] for z in ok],[c[z] for z in ok],[v[z] for z in ok]
    near=lambda p: bi[p] if isinstance(p,str) else int(np.argmin(np.linalg.norm(P[:,:len(p)]-np.array(p),axis=1)))
    forced=[]
    for a,b in fx.get('link',[]):
        a,b=near(a),near(b); r.append(a);c.append(b);v.append(np.linalg.norm(Q[a]-Q[b])**1.3); forced.append((a,b))
    # join islands with their closest pair
    from scipy.sparse.csgraph import connected_components
    while True:
        G=csr_matrix((v,(r,c)),shape=(n,n)); G=G.minimum(G.T)+0 if False else G
        nc,lab=connected_components(G,directed=False)
        if nc==1: break
        s=lab==lab[0]; dd,jj=cKDTree(Q[~s]).query(Q[s]); a=int(np.argmin(dd)); A=np.where(s)[0][a]; Bx=np.where(~s)[0][jj[a]]
        r.append(A);c.append(Bx);v.append(max(dd[a],.5)**2.4)
    # duplicates would be summed: keep the cheapest
    best={}
    for a,b,w in zip(r,c,v):
        e=(min(a,b),max(a,b)); best[e]=min(w,best.get(e,1e18))
    G=csr_matrix((list(best.values()),([e[0] for e in best],[e[1] for e in best])),shape=(n,n))
    order=[0]+[bi[x] for x in keys]; route=[]
    dist,pred=dijkstra(G,directed=False,indices=order,return_predecessors=True)
    for a,b in zip(range(len(order)-1),order[1:]):
        p=[b]
        while p[-1]!=order[a]: p.append(int(pred[a][p[-1]]))
        route.append(p[::-1])
    return dict(forced=forced,P=P,Q=Q,G=G,route=route,keys=keys,bi=bi,o=o,ids=ids)
R={k:build(k) for k in I}
# wings on one map: every point goes to the wing whose route is closest through the graph
MASK={}
for w in WINGS:
    ds=[]
    for k in w:
        S=R[k]; src=sorted({x for p in S['route'] for x in p})
        ds.append(dijkstra(S['G'],directed=False,indices=src,min_only=True)[:len(R[w[0]]['P'])-len(R[w[0]]['keys'])] if 0 else dijkstra(S['G'],directed=False,indices=src,min_only=True))
    # points are listed in the same order for all wings of a map apart from the entrance/bosses
    m=min(len(R[k]['P'])-len(R[k]['keys']) for k in w)
    near=np.argmin(np.array([d[:m] for d in ds]),axis=0)
    for q,k in enumerate(w):
        mk=np.zeros(len(R[k]['P']),bool); mk[:m]=near==q; mk[[x for p in R[k]['route'] for x in p]]=True; mk[-len(R[k]['keys']):]=True; mk[0]=True; MASK[k]=mk
def circle(P):
    c=(P.min(0)+P.max(0))/2
    for i in range(4000):
        d=P-c; j=np.argmax((d**2).sum(1)); c=c+d[j]/(i+2)
    return c,np.sqrt(((P-c)**2).sum(1).max())
def layout(k,maxn=260):
    S=R[k]; P=S['P']; o=S['o']
    keep=MASK.get(k,np.ones(len(P),bool)).copy()
    # stray spawns (outside world, floating helpers): far from the route through empty space
    src=sorted({x for p in S['route'] for x in p})
    T=minimum_spanning_tree(S['G']).tocoo()
    hop=dict()
    adj={}
    for a,b in zip(T.row,T.col):
        L=np.linalg.norm(S['Q'][a]-S['Q'][b]); adj.setdefault(a,[]).append((b,L)); adj.setdefault(b,[]).append((a,L))
    seen=set(src); st=list(src); edges=list(S['forced']); seen|={x for e in edges for x in e}
    while st:
        a=st.pop()
        for b,L in adj.get(a,[]):
            if b not in seen and L<65 and keep[b]: seen.add(b); st.append(b); edges.append((a,b))
    for p in S['route']: edges+=list(zip(p,p[1:]))
    f=np.array([math.cos(o),math.sin(o)]); g=np.array([math.sin(o),-math.cos(o)])
    X=np.stack([P[:,:2]@g,-(P[:,:2]@f)],1)
    use=sorted(seen); c,rad=circle(X[use]); rad+=8
    scale=min(501,334*1.0)/rad if 0 else None
    # fit the 1002x668 canvas upright, centred
    lo,hi=X[use].min(0)-8,X[use].max(0)+8
    mid=c; half=np.maximum(np.abs(hi-mid),np.abs(lo-mid)); sc=min(501/half[0],334/half[1])*.97
    N=(X-mid)*sc+[501,334]
    r=max(5.5,rad/38)
    while True:
        samp=[]
        for a,b in edges:
            L=np.linalg.norm(X[a]-X[b]); m=max(1,int(L/(r*.5)))
            samp+= [X[a]+(X[b]-X[a])*q/m for q in range(m+1)]
        samp=np.array(samp); out=[]; used=np.zeros(len(samp),bool); t=cKDTree(samp)
        for q in range(len(samp)):
            if not used[q]: out.append(samp[q]); used[t.query_ball_point(samp[q],r*.85)]=True
        if len(out)<=maxn: break
        r*=1.07
    F=(np.array(out)-mid)*sc+[501,334]
    return dict(N=N,F=F,r=r*sc,route=S['route'],keys=S['keys'],bi=S['bi'],rad=rad*sc,o=o,yd=sc)
if __name__=='__main__' and sys.argv[1]!='export':
    from PIL import Image,ImageDraw,ImageFont
    font=ImageFont.truetype('/System/Library/Fonts/Supplemental/Arial.ttf',22)
    ks=sys.argv[2:] or list(I); per=9
    for s in range(0,len(ks),per):
        im=Image.new('RGB',(3*1010,3*680),(60,60,60))
        for q,k in enumerate(ks[s:s+per]):
            L=layout(k); t=Image.new('RGB',(1002,668),(41,31,20)); d=ImageDraw.Draw(t)
            for x,y in L['F']: d.ellipse([x-L['r']-3,y-L['r']-3,x+L['r']+3,y+L['r']+3],fill=(20,14,8))
            for x,y in L['F']: d.ellipse([x-L['r'],y-L['r'],x+L['r'],y+L['r']],fill=(112,88,56))
            for p in L['route']: d.line([tuple(L['N'][j]) for j in p],fill=(240,200,110),width=3)
            for n,b in enumerate(L['keys']):
                x,y=L['N'][L['bi'][b]]; d.ellipse([x-9,y-9,x+9,y+9],fill=(200,30,30)); d.text((x+10,y-12),f"{n+1} {b}",font=font,fill='white')
            x,y=L['N'][0]; d.ellipse([x-10,y-10,x+10,y+10],fill=(40,220,80)); d.text((8,6),f"{k} n={len(L['F'])} r={L['r']:.0f}",font=font,fill=(255,255,0))
            im.paste(t,((q%3)*1010,(q//3)*680))
        im.resize((1818,1224)).save(f"{sys.argv[1]}{s//per}.png")
def rdp(p,eps):
    if len(p)<3: return p
    a,b=p[0],p[-1]; ab=b-a; n=np.hypot(*ab)
    d=np.array([np.hypot(*(q-a)) if n<1e-6 else abs(ab[0]*(q-a)[1]-ab[1]*(q-a)[0])/n for q in p[1:-1]]); i=int(d.argmax())+1
    return [a,b] if d[i-1]<eps else rdp(p[:i+1],eps)[:-1]+rdp(p[i:],eps)
def export(path):
    o=["-- RaidCompass schematics of instances without a map in the 3.3.5a client.",
       "-- GENERATED by tools/schematics/gen.py from AzerothCore 3.3.5a spawn coordinates, do not edit by hand.",
       "-- Up = the direction a player faces when entering. floor and route: x,y pairs on the 1002x668 canvas.",
       "local RC = RaidCompass",""]
    for k in I:
        L=layout(k); N=L['N']; pos={b:N[L['bi'][b]].copy() for b in L['keys']}
        ks=list(pos)
        for it in range(60): # keep markers readable: push apart bosses standing in the same spot
            for a in range(len(ks)):
                for b in range(a+1,len(ks)):
                    d=pos[ks[b]]-pos[ks[a]]; m=np.hypot(*d)
                    if m<44:
                        u=d/m if m>1 else np.array([0.,1.]); pos[ks[a]]-=u*(44-m)/2; pos[ks[b]]+=u*(44-m)/2
        c=lambda v,h:min(.98,max(.02,v/h))
        o.append(f'RC:RegisterLayout("{k}", {{'); o.append(f"  facing = {L['o']:.3f}, radius = {min(601,L['rad']+12):.0f}, dot = {L['r']:.1f},"); o.append("  nodes = {")
        o.append(f"    entrance = {{ x = {c(N[0][0],1002):.3f}, y = {c(N[0][1],668):.3f}, kind = \"entrance\" }},")
        for b in ks: o.append(f"    {b} = {{ x = {c(pos[b][0],1002):.3f}, y = {c(pos[b][1],668):.3f}, boss = \"{b}\" }},")
        o.append("  },"); o.append("  route = {")
        for b,p in zip(L['keys'],L['route']):
            q=rdp([N[j] for j in p],4); o.append(f"    {b} = {{ "+", ".join(f"{x:.0f},{y:.0f}" for x,y in q)+" },")
        o.append("  },"); o.append("  floor = { "+", ".join(f"{x:.0f},{y:.0f}" for x,y in L['F'])+" },"); o+=["})",""]
    open(path,'w').write("\n".join(o))
if __name__=='__main__' and sys.argv[1]=='export': export(sys.argv[2])
