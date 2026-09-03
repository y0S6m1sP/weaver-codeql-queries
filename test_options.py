import glob
import os
from pathlib import Path

cwd = Path.cwd()
jar_pattern = str(cwd / "dependencies/target/dependency/*.jar")
jars = sorted(glob.glob(jar_pattern))

cp = ":".join(jars)

output_file = cwd / "tests/options"
output_file.parent.mkdir(parents=True, exist_ok=True)

content = f"//semmle-extractor-options: --javac-args -cp {cp}\n"
output_file.write_text(content, encoding="utf-8")