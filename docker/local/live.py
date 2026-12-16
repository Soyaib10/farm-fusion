import os
import json,secrets,urllib.request as u,urllib.error
headers={'Content-Type':'application/json'}
def post(path,**data):
    req=u.Request('http://api:8080/api/v1/'+path,json.dumps(data).encode(),headers)
    try:
        with u.urlopen(req,timeout=12) as res:
            print(path,res.status)
            return json.load(res)
    except urllib.error.HTTPError as e:
        print(e.code,e.read()[:300])
        raise
user=dict(email=os.environ["LOCAL_LIVE_TARGET"],password="Local1!"+secrets.token_hex(16))
post('auth/register',name='Local Demo',**user)
headers['Authorization']='Bearer '+post('auth/login',**user)['auth']['access_token']
farm=post('farms',name='Dhaka Live Test',latitude=23.81,longitude=90.41)['farm']
post('farms/'+farm['id']+'/weather-alerts',metric='temperature',operator='>',value=10)
