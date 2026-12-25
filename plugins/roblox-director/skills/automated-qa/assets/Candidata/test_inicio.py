"""Regresión local de inicio y reanudación. Ejecución reservada al usuario."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest


class InicioLocal(unittest.TestCase):
    def test_fichas_y_reanudacion(self):
        skills = Path(__file__).resolve().parents[3]
        starter = skills / "create-game" / "scripts" / "start.py"
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            def invoke(*args):
                return subprocess.run(
                    [sys.executable, "-B", str(starter), *args, "--root", str(root)],
                    capture_output=True, text=True, encoding="utf8", errors="replace", check=True
                ).stdout
            invoke("/create-game", "--idea", "Construir un faro", "--vehicles", "--write")
            plan = root / "DirectorPlan"
            manifest = json.loads((plan / "direccion.json").read_text(encoding="utf8"))
            for name in ("movilidad.md", "actualizacion.md", "arte.md", "diseno.md"):
                self.assertIn(name, manifest["planningFiles"])
                self.assertTrue((plan / name).is_file())
            files = [p for p in root.rglob("*") if p.is_file()]
            before = {p: p.read_bytes() for p in files}
            summary = json.loads(invoke("resume"))
            self.assertIn("movilidad.md", summary["active"]["expected"])
            self.assertEqual(summary["active"]["missingOrEmpty"], [])
            self.assertEqual(summary["alerts"], [])
            self.assertEqual(before, {p: p.read_bytes() for p in root.rglob("*") if p.is_file()})


if __name__ == "__main__":
    unittest.main()
