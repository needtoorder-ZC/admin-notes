DROP TABLE IF EXISTS notes;
CREATE TABLE notes (
  note_id int(11) NOT NULL auto_increment,
  id int(11) NOT NULL,
  table_name varchar(32) NOT NULL, 
  data varchar(2048) NOT NULL, 
  PRIMARY KEY(note_id), 
  KEY (id)
) ENGINE=MyISAM;
