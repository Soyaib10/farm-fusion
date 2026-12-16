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
user=dict(email='demo-'+secrets.token_hex(4)+'@example.com',password='Local1!'+secrets.token_hex(14))
post('auth/register',name='Local Demo',**user)
headers['Authorization']='Bearer '+post('auth/login',**user)['auth']['access_token']
print(post('recommend/crop',N=90,P=42,K=43,temperature=20.9,humidity=82,ph=6.5,rainfall=203))
print(post('recommend/fertilizer',temperature=26,humidity=52,soil_moisture=38,soil_type='Sandy',crop_type='Maize',nitrogen=37,potassium=0,phosphorous=0))
farm=post('farms',name='Dhaka Demo',latitude=23.81,longitude=90.41)['farm']
post('farms/'+farm['id']+'/weather-alerts',metric='temperature',operator='>',value=30)
