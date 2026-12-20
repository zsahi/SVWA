from PIL import Image
from pathlib import Path
p=Path('C:/Users/LENOVO/Desktop/netscan/SVWA/.banner-build')
for i in (1,2):
 im=Image.open(p/f'banner-{i}.png')
 assert im.size==(2560,1440)
 im.crop((508,509,2052,931)).save(p/f'mobile-{i}.png')
 im.crop((0,509,2560,931)).save(p/f'desktop-{i}.png')
print('Created desktop and mobile crop previews')
