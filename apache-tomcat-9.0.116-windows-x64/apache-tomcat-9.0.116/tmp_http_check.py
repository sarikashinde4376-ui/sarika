import urllib.request
import urllib.error
import re

url = 'http://localhost:8081/jpetstore/actions/Catalog.action?viewCategory=&categoryId=DOGS'
try:
    with urllib.request.urlopen(url, timeout=10) as r:
        body = r.read(10240).decode('utf-8', 'replace')
        print('STATUS', r.status)
        m = re.search('<title>(.*?)</title>', body, re.I | re.S)
        print('TITLE', m.group(1).strip() if m else 'NONE')
        print('BODY-FIRST-LINE', body.splitlines()[0] if body else '')
except urllib.error.HTTPError as e:
    print('HTTP_ERROR', e.code, e.reason)
    print(e.read(1024).decode('utf-8', 'replace')[:400])
except Exception as e:
    print('ERROR', type(e).__name__, e)
