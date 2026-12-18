import zipfile,re,sys
JAR=r"C:\Program Files (x86)\Steam\steamapps\workshop\content\108600\3809306528\mods\Viewpoint\42\media\java\client\Viewpoint.jar"
z=zipfile.ZipFile(JAR)
t=re.sub(r"\\\r?\n\s*","",z.read("viewpoint/shaderpacks/default/pack.properties").decode())
pre={};defs={}
for l in t.splitlines():
    m=re.match(r"option\.(\w+)\.preset\.(\w+)=(.*)",l)
    if m: pre.setdefault(m[1],{})[m[2]]=m[3].strip();continue
    m=re.match(r"option\.(\w+)\.default=(.*)",l)
    if m: defs[m[1]]=m[2].strip()
# graphics table decoded from GraphicsPresets.<clinit> (columns: Potato, Low, Default, High, Ultra)
TABLE="""graphics.mode Vanilla Modern Modern Modern Modern
lod.farBlocks 8 20 32 48 64
lod.boxesFineBlocks 2 3 3 6 8
lod.boxesMidBlocks 4 6 6 12 16
lod.boxesCoarseBlocks 8 12 12 24 32
lod.farColoursFullBlocks 8 16 24 32 48
lod.farColoursHalfBlocks 16 32 48 64 64
lod.shellFullBlocks 1 2 3 6 8
lod.shellLiteBlocks 4 6 10 16 24
lod.treeShare 0.25 0.375 0.5 0.75 1.0
lod.treesFadeBlocks 6 8 12 20 24
lod.treesGoneBlocks 12 16 36 56 64
lod.interiorFurniture false false false false true
lod.groundTexelsFull 4 4 8 8 16
lod.groundTexelsLite 0 1 2 2 4
lod.fullRateCharacters 8 16 32 64 128
lod.packRing 0 3 6 8 10
floors.detailShare 0.5 0.5 1.0 1.0 1.5
floors.detailChunks 4 6 8 10 12
tracers.quality Low Medium High Ultra Extreme
rain.drops Low Medium High Ultra Extreme
rain.windscreen Low Medium High Ultra Extreme
grass.quality Low Medium Ultra Ultra Extreme
far.shellUploadMb 2.0 3.0 4.0 6.0 8.0
far.cellUploadMb 1.0 1.5 2.0 3.0 4.0
memory.nearMeshMiB 384 384 512 640 768
memory.lightAtlasMiB 48 48 64 96 128
memory.shellMiB 192 384 768 1536 2048
memory.farMiB 64 96 192 320 640
memory.modelMeshMiB 160 192 256 384 512
memory.cpuCacheMiB 160 192 320 512 768
memory.floorMiB 128 256 512 768 1024
memory.wallMiB 64 96 128 160 192
memory.packMiB 384 384 768 1024 1536
memory.minecraftMiB 2048 3072 4096 6144 8192
memory.corpseMiB 256 256 256 512 1024
corpses.models false false true true true
corpses.most 256 256 256 512 512
corpses.every false false false false true
corpses.inView true true true true false
sound.doppler false true true true true"""
COL={"Potato":0,"Low":1,"Default":2}
PACKCOL={"Potato":"potato","Low":"low","Default":None}
P=[("desempenho","Desempenho","Potato","Potato",{"grass.density":"1.0"},
    "Menor custo. Equivale ao preset 'Low' da interface do Viewpoint (interno Potato): modo grafico Vanilla, sem sombras de AO/reflexos, grama Low, distancia 8 blocos."),
   ("equilibrado","Equilibrado","Low","Low",{"grass.density":"1.5"},
    "Padrao recomendado e o MEDIDO nesta VM (~38-50 FPS). Preset 'Medium' da interface (interno Low), pacote de shaders Low."),
   ("qualidade","Qualidade","Default","Default",{"grass.density":"1.5"},
    "Mais bonito e mais pesado. Preset 'High' da interface (interno Default), pacote de shaders Default (AO, reflexos high, neve medium). Espere FPS menor.")]
for fn,label,g,pk,extra,desc in P:
    out=[f"# Preset grafico '{label}' do ModpackCoop (Viewpoint 0.1.7.2)",f"# {desc}",
         "# Aplicar SOMENTE com o jogo fechado: ModpackCoop.bat -> Preset grafico (faz backup de viewpoint-live.properties).",
         "# Gerado a partir das tabelas internas do Viewpoint.jar (GraphicsPresets e shaderpacks/default/pack.properties).",
         f"graphics.preset={g}",f"packPreset.default={pk}"]
    c=COL[g]
    for row in TABLE.splitlines():
        k,*v=row.split(); out.append(f"{k}={v[c]}")
    for k in sorted(pre):
        col=PACKCOL[pk]
        val=pre[k].get(col) if col else None
        if val is None: val=defs.get(k)
        if val is None: continue
        out.append(f"pack.default.{k}={val}")
    for k,v in extra.items(): out.append(f"{k}={v}")
    open(sys.argv[1]+f"/{fn}.properties","w",encoding="utf-8",newline="\r\n").write("\n".join(out)+"\n")
    print(fn,len(out))
