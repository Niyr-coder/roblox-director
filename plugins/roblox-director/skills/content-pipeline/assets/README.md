# Lumen · pez farol
Desde assets usa Python sin -O y Blender 5.2.2 en PATH. Para reconstruir en un directorio nuevo desde PowerShell usa

    python -B ../scripts/assets.py
    python -B ../scripts/test_assets.py
    blender --background --factory-startup --python-exit-code 1 --python ../scripts/model.py -- ../revision
    Copy-Item lumen.json ../revision/
    blender --background --factory-startup --python-exit-code 1 --python ../scripts/roundtrip.py -- ../revision

El script de modelado parte de lumen.json. Conserva los cambios manuales del maestro en una rama separada antes de regenerar. Compara retrato, nombres, posiciones, paleta y escalas. Las exportaciones pueden variar en bytes. Recalcula tamaños y SHA-256 solo para revisiones aprobadas y actualiza catalog.json. Para regenerar la receta en una copia usa

    python -B -c "import sys,pathlib;sys.path.insert(0,'../scripts');import assets;pathlib.Path('../revision/Lumen.luau').write_text(assets.runtime(assets.read_json(assets.ROOT/'lumen.json')),encoding='utf8')"

Compara y sustituye el derivado de PrismaLab tras revisión. Exclúyelo de reformateo manual. Repite QA. El catálogo cubre archivos locales. No publica, comprueba licencias externas ni sustituye la prueba de importación en Studio. El retrato es un render de Blender.
