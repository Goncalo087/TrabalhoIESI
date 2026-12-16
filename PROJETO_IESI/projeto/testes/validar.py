# Validação independente do esquema relacional em SQLite.
import sqlite3
from pathlib import Path
p=Path(__file__).parent.parent/'sql'
c=sqlite3.connect(':memory:');c.execute('PRAGMA foreign_keys=ON')
schema="CREATE TABLE colecao(id INT PRIMARY KEY, nome VARCHAR(80) NOT NULL UNIQUE);\nCREATE TABLE material(id INT PRIMARY KEY, nome VARCHAR(80) NOT NULL UNIQUE);\nCREATE TABLE componente(id INT PRIMARY KEY, nome VARCHAR(80) NOT NULL UNIQUE);\nCREATE TABLE tamanho(id INT PRIMARY KEY, numero INT NOT NULL UNIQUE CHECK(numero BETWEEN 30 AND 49));\nCREATE TABLE modelo(id INT PRIMARY KEY, referencia VARCHAR(20) NOT NULL UNIQUE, nome VARCHAR(80) NOT NULL, colecao_id INT NOT NULL REFERENCES colecao(id));\nCREATE TABLE variante(id INT PRIMARY KEY, modelo_id INT NOT NULL REFERENCES modelo(id), tamanho_id INT NOT NULL REFERENCES tamanho(id), UNIQUE(modelo_id,tamanho_id));\nCREATE TABLE estrutura(id INT PRIMARY KEY, variante_id INT NOT NULL REFERENCES variante(id), componente_id INT NOT NULL REFERENCES componente(id), material_id INT NOT NULL REFERENCES material(id), quantidade DECIMAL(8,3) NOT NULL CHECK(quantidade>0), unidade VARCHAR(8) NOT NULL CHECK(unidade IN ('par','m2','un')), UNIQUE(variante_id,componente_id));"
c.executescript(schema)
c.executescript((p/'02_dados.sql').read_text().replace('USE forma;',''))
for line in (p/'03_consultas.sql').read_text().splitlines():
 if line.startswith('SELECT'): print(len(c.execute(line).fetchall()), 'linhas')
assert c.execute('SELECT COUNT(*) FROM estrutura').fetchone()[0]==240
print('Validação concluída')
