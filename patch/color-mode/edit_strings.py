
import struct,sys
src,dst=sys.argv[1:3]; new=dict(a.split('=',1) for a in sys.argv[3:]); new={int(k,16):v for k,v in new.items()}
d=bytearray(open(src,'rb').read()); U=struct.unpack_from
t,hs,size,npk=U('<HHII',d,0); assert t==2 and size==len(d)
p=hs; pt,phs,psz,n,ns,flags,so,sty=U('<HHIIIIII',d,p); assert pt==1 and phs==28
utf8=bool(flags&0x100); print('pool strings',n,'styles',ns,'utf8',utf8)
offs=list(U('<%dI'%n,d,p+28)); stoffs=list(U('<%dI'%ns,d,p+28+4*n))
send=sty if ns else psz
sdata=bytes(d[p+so:p+send]); stdata=bytes(d[p+sty:p+psz]) if ns else b''
# styles index the first ns strings; appended strings go at the end
def enc(s):
  if utf8:
    b=s.encode(); f=lambda x: bytes([x]) if x<128 else bytes([0x80|x>>8,x&255]); return f(len(s))+f(len(b))+b+b'\0'
  b=s.encode('utf-16le'); return struct.pack('<H',len(s))+b+b'\0\0'
sd=bytearray(sdata); idx={}
for v in new.values():
  if v not in idx: idx[v]=n+len(idx); offs.append(len(sd)); sd+=enc(v)
while len(sd)%4: sd+=b'\0'
nn=len(offs); so2=28+4*nn+4*ns; sty2=so2+len(sd) if ns else 0
body=struct.pack('<%dI'%nn,*offs)+struct.pack('<%dI'%ns,*stoffs)+bytes(sd)+stdata
f2=flags & ~1
pool=struct.pack('<HHIIIIII',1,28,28+len(body),nn,ns,f2,so2,sty2)+body
rest=bytearray(d[p+psz:]); done={k:0 for k in new}
q=0
while q<len(rest):
  ct,chs,csz=U('<HHI',rest,q)
  if ct==0x200:
    pid=U('<I',rest,q+8)[0]; r=q+chs; end=q+csz
    while r<end:
      tt,ths,tsz=U('<HHI',rest,r)
      if tt==0x201:
        tid,tf,_,ec,es=U('<BBHII',rest,r+8)
        for k in new:
          if k>>24==pid and (k>>16)&255==tid:
            e=k&0xffff
            if tf&1:
              for j in range(ec):
                ii,oo=U('<HH',rest,r+ths+4*j)
                if ii==e: o=oo*4; break
              else: continue
            else:
              if e>=ec: continue
              o=U('<I',rest,r+ths+4*e)[0]
              if o==0xffffffff: continue
            x=r+es+o; esz,ef=U('<HH',rest,x); assert not ef&1, 'complex'
            assert rest[x+esz+3]==3,'not string'
            struct.pack_into('<I',rest,x+esz+4,idx[new[k]]); done[k]+=1
      r+=tsz
  q+=csz
print({hex(k):v for k,v in done.items()}); assert all(done.values())
out=struct.pack('<HHII',2,hs,hs+len(pool)+len(rest),npk)+bytes(d[12:hs])+pool+bytes(rest)
open(dst,'wb').write(out); print(len(d),'->',len(out))
