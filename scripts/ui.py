import re,sys
x=open(sys.argv[1]).read()
print("pkg:", sorted(set(re.findall(r'package="([^"]+)"',x))))
for m in re.finditer(r'<node[^>]*?>',x):
    n=m[0]
    t=re.search(r'text="([^"]*)"',n); d=re.search(r'content-desc="([^"]*)"',n); b=re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"',n)
    c=re.search(r'checked="(true|false)"',n); ck=re.search(r'checkable="true"',n)
    lab=(t and t[1]) or (d and d[1]) or ""
    if (lab or ck) and b and len(lab)<60:
        print(repr(lab), (int(b[1])+int(b[3]))//2,(int(b[2])+int(b[4]))//2, ("checked="+c[1]) if ck and c else "")
