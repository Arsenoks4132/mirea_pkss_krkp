"""Искусственная сеть для рисунка и контрольных расчётов. Время в с, длина в м."""
from heapq import heappush, heappop

points = dict(A=(2,3), B=(9,3), X=(2,5), Y=(8,1), P=(5,3), E=(4,1),
              U=(0,3), Q=(1,1), O=(11,3))
arcs = [('A','X',180,900), ('X','P',300,1800), ('A','P',540,2400),
        ('B','Y',120,700), ('Y','P',240,1600), ('A','E',300,1600),
        ('Y','E',180,1400), ('A','U',240,1200)]
# Номер редакции -> код зоны -> база и крайние абсциссы. Общий интервал y = [0,6].
editions={1:{10:('A',0,6),20:('B',4,10)},2:{10:('A',0,6),20:('B',6,10)}}

def path(start,target,roads):
    q=[(0,start,0)]
    visited=set()
    while q:
        t,chain,l=heappop(q)
        here=chain[-1]
        if here in visited:continue
        if here==target:return t,l,chain
        visited.add(here)
        for a,b,dt,dl in roads:
            if a==here:heappush(q,(t+dt,chain+b,l+dl))
    return None

def covers(v,x,y):
    return {z:base for z,(base,left,right) in editions[v].items() if left<=x<=right and 0<=y<=6}

def check(target,v=1,roads=arcs,timeout=None):
    zones=covers(v,*points[target])
    if not zones:return (), 'Вне зоны'
    results=[(r[0],z,r[1],r[2]) for z,b in zones.items() if z!=timeout and (r:=path(b,target,roads))]
    if timeout in zones:return tuple(zones), 'Сбой расчёта'
    return tuple(zones),min(results) if results else 'Нет пути'

def verify():
    cases=[
        ('X',{},((10,),(180,10,900,'AX'))),
        ('U',{},((10,),(240,10,1200,'AU'))),
        ('P',{},((10,20),(360,20,2300,'BYP'))),
        ('E',{},((10,20),(300,10,1600,'AE'))),
        ('Q',{},((10,),'Нет пути')),
        ('O',{},((),'Вне зоны')),
        ('P',dict(roads=[a for a in arcs if a[0]!='B']),((10,20),(480,10,2700,'AXP'))),
        ('P',dict(timeout=20),((10,20),'Сбой расчёта')),
        ('P',dict(v=2),((10,),(480,10,2700,'AXP')))]
    for i,(p,options,expected) in enumerate(cases,1):
        got=check(p,**options)
        if got!=expected:raise ValueError((p,expected,got))
        print(i,p,got)
    for x,expected in [(5,(10,)),(6,(10,20)),(7,(20,))]:
        got=tuple(covers(2,x,3))
        if got!=expected:raise ValueError((x,expected,got))
        print('Редакция 2, точка', (x,3),got)
    assert path('B','E',arcs)==(300,2100,'BYE')
    assert path('A','P',arcs)==(480,2700,'AXP')

if __name__=='__main__':verify()
