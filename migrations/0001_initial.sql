CREATE TABLE IF NOT EXISTS records(id TEXT PRIMARY KEY, kind TEXT NOT NULL, parent TEXT NOT NULL, name TEXT NOT NULL, extra TEXT NOT NULL DEFAULT '');
CREATE TABLE IF NOT EXISTS progress(student TEXT, item TEXT, status INTEGER CHECK(status BETWEEN 0 AND 2), teacher TEXT, updated TEXT, PRIMARY KEY(student,item));

CREATE UNIQUE INDEX IF NOT EXISTS unique_class_number ON records(parent,extra) WHERE kind='student' AND extra<>'';

CREATE TABLE IF NOT EXISTS metadata(id TEXT PRIMARY KEY, pages TEXT NOT NULL DEFAULT '', hidden INTEGER NOT NULL DEFAULT 0 CHECK(hidden IN (0,1)));
CREATE TABLE IF NOT EXISTS smartschool(class_id TEXT NOT NULL, item TEXT NOT NULL, done INTEGER NOT NULL CHECK(done IN (0,1)), PRIMARY KEY(class_id,item));
CREATE TABLE IF NOT EXISTS teacher_passwords (id TEXT PRIMARY KEY CHECK(id IN ('A','B')), salt TEXT NOT NULL, hash TEXT NOT NULL);
CREATE TABLE IF NOT EXISTS item_weeks (id TEXT PRIMARY KEY, week INTEGER NOT NULL CHECK(week BETWEEN 0 AND 53));

CREATE TABLE IF NOT EXISTS sessions(token TEXT PRIMARY KEY, teacher TEXT NOT NULL, expires INTEGER NOT NULL);
CREATE TABLE IF NOT EXISTS revision(id INTEGER PRIMARY KEY, version INTEGER NOT NULL);
INSERT OR IGNORE INTO revision VALUES(1,0);
CREATE TRIGGER IF NOT EXISTS rev_records_insert AFTER INSERT ON records BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_records_update AFTER UPDATE ON records BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_records_delete AFTER DELETE ON records BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_progress_insert AFTER INSERT ON progress BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_progress_update AFTER UPDATE ON progress BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_progress_delete AFTER DELETE ON progress BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_metadata_insert AFTER INSERT ON metadata BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_metadata_update AFTER UPDATE ON metadata BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_metadata_delete AFTER DELETE ON metadata BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_smartschool_insert AFTER INSERT ON smartschool BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_smartschool_update AFTER UPDATE ON smartschool BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_smartschool_delete AFTER DELETE ON smartschool BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_item_weeks_insert AFTER INSERT ON item_weeks BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_item_weeks_update AFTER UPDATE ON item_weeks BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS rev_item_weeks_delete AFTER DELETE ON item_weeks BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;

CREATE TABLE IF NOT EXISTS writing_scores(student TEXT NOT NULL,item TEXT NOT NULL,score REAL CHECK(score BETWEEN 0 AND 5),teacher TEXT NOT NULL,updated TEXT NOT NULL,PRIMARY KEY(student,item));
CREATE TRIGGER IF NOT EXISTS writing_insert AFTER INSERT ON writing_scores BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS writing_update AFTER UPDATE ON writing_scores BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS writing_delete AFTER DELETE ON writing_scores BEGIN UPDATE revision SET version=version+1 WHERE id=1; END;
CREATE TRIGGER IF NOT EXISTS writing_cleanup AFTER DELETE ON records BEGIN DELETE FROM writing_scores WHERE student=OLD.id OR item=OLD.id; END;

CREATE TABLE IF NOT EXISTS personal_config(id INTEGER PRIMARY KEY CHECK(id=1),school TEXT NOT NULL,name_a TEXT NOT NULL,name_b TEXT NOT NULL,co INTEGER NOT NULL,logo TEXT NOT NULL);
