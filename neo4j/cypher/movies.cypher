// Movies graph for IE 310 Lesson 1: Person and Movie nodes with ACTED_IN and DIRECTED relationships.
// Written for this course from public film credits. Safe to run more than once: it uses MERGE,
// so re-running updates the same nodes instead of duplicating them.

CREATE CONSTRAINT person_name IF NOT EXISTS FOR (p:Person) REQUIRE p.name IS UNIQUE;
CREATE CONSTRAINT movie_title IF NOT EXISTS FOR (m:Movie) REQUIRE m.title IS UNIQUE;

UNWIND [
  ['The Matrix', 1999], ['The Matrix Reloaded', 2003], ['John Wick', 2014], ['Speed', 1994],
  ["The Devil's Advocate", 1997], ['Forrest Gump', 1994], ['Cast Away', 2000],
  ['Apollo 13', 1995], ['The Green Mile', 1999], ['That Thing You Do!', 1996],
  ['Sleepless in Seattle', 1993], ['When Harry Met Sally', 1989], ['A Few Good Men', 1992],
  ['Top Gun', 1986], ['Jerry Maguire', 1996]
] AS row
MERGE (m:Movie {title: row[0]})
SET m.released = row[1];

UNWIND [
  ['Keanu Reeves', 1964], ['Laurence Fishburne', 1961], ['Carrie-Anne Moss', 1967],
  ['Hugo Weaving', 1960], ['Lana Wachowski', 1965], ['Lilly Wachowski', 1967],
  ['Ian McShane', 1942], ['Willem Dafoe', 1955], ['Chad Stahelski', 1968],
  ['Sandra Bullock', 1964], ['Dennis Hopper', 1936], ['Jan de Bont', 1943],
  ['Al Pacino', 1940], ['Charlize Theron', 1975], ['Taylor Hackford', 1944],
  ['Tom Hanks', 1956], ['Robin Wright', 1966], ['Gary Sinise', 1955], ['Robert Zemeckis', 1952],
  ['Helen Hunt', 1963], ['Kevin Bacon', 1958], ['Bill Paxton', 1955], ['Ron Howard', 1954],
  ['Michael Clarke Duncan', 1957], ['Frank Darabont', 1959], ['Liv Tyler', 1977],
  ['Meg Ryan', 1961], ['Nora Ephron', 1941], ['Billy Crystal', 1948], ['Rob Reiner', 1947],
  ['Tom Cruise', 1962], ['Jack Nicholson', 1937], ['Demi Moore', 1962],
  ['Kelly McGillis', 1957], ['Val Kilmer', 1959], ['Tony Scott', 1944],
  ['Cuba Gooding Jr.', 1968], ['Renée Zellweger', 1969], ['Cameron Crowe', 1957]
] AS row
MERGE (p:Person {name: row[0]})
SET p.born = row[1];

// [actor, movie, role]
UNWIND [
  ['Keanu Reeves', 'The Matrix', 'Neo'], ['Laurence Fishburne', 'The Matrix', 'Morpheus'],
  ['Carrie-Anne Moss', 'The Matrix', 'Trinity'], ['Hugo Weaving', 'The Matrix', 'Agent Smith'],
  ['Keanu Reeves', 'The Matrix Reloaded', 'Neo'], ['Laurence Fishburne', 'The Matrix Reloaded', 'Morpheus'],
  ['Carrie-Anne Moss', 'The Matrix Reloaded', 'Trinity'], ['Hugo Weaving', 'The Matrix Reloaded', 'Agent Smith'],
  ['Keanu Reeves', 'John Wick', 'John Wick'], ['Ian McShane', 'John Wick', 'Winston'],
  ['Willem Dafoe', 'John Wick', 'Marcus'],
  ['Keanu Reeves', 'Speed', 'Jack Traven'], ['Sandra Bullock', 'Speed', 'Annie Porter'],
  ['Dennis Hopper', 'Speed', 'Howard Payne'],
  ['Keanu Reeves', "The Devil's Advocate", 'Kevin Lomax'], ['Al Pacino', "The Devil's Advocate", 'John Milton'],
  ['Charlize Theron', "The Devil's Advocate", 'Mary Ann Lomax'],
  ['Tom Hanks', 'Forrest Gump', 'Forrest Gump'], ['Robin Wright', 'Forrest Gump', 'Jenny Curran'],
  ['Gary Sinise', 'Forrest Gump', 'Lieutenant Dan Taylor'],
  ['Tom Hanks', 'Cast Away', 'Chuck Noland'], ['Helen Hunt', 'Cast Away', 'Kelly Frears'],
  ['Tom Hanks', 'Apollo 13', 'Jim Lovell'], ['Kevin Bacon', 'Apollo 13', 'Jack Swigert'],
  ['Bill Paxton', 'Apollo 13', 'Fred Haise'], ['Gary Sinise', 'Apollo 13', 'Ken Mattingly'],
  ['Tom Hanks', 'The Green Mile', 'Paul Edgecomb'], ['Michael Clarke Duncan', 'The Green Mile', 'John Coffey'],
  ['Tom Hanks', 'That Thing You Do!', 'Mr. White'], ['Liv Tyler', 'That Thing You Do!', 'Faye Dolan'],
  ['Tom Hanks', 'Sleepless in Seattle', 'Sam Baldwin'], ['Meg Ryan', 'Sleepless in Seattle', 'Annie Reed'],
  ['Billy Crystal', 'When Harry Met Sally', 'Harry Burns'], ['Meg Ryan', 'When Harry Met Sally', 'Sally Albright'],
  ['Tom Cruise', 'A Few Good Men', 'Daniel Kaffee'], ['Jack Nicholson', 'A Few Good Men', 'Colonel Nathan Jessep'],
  ['Demi Moore', 'A Few Good Men', 'Joanne Galloway'], ['Kevin Bacon', 'A Few Good Men', 'Captain Jack Ross'],
  ['Tom Cruise', 'Top Gun', 'Maverick'], ['Kelly McGillis', 'Top Gun', 'Charlie'],
  ['Val Kilmer', 'Top Gun', 'Iceman'],
  ['Tom Cruise', 'Jerry Maguire', 'Jerry Maguire'], ['Cuba Gooding Jr.', 'Jerry Maguire', 'Rod Tidwell'],
  ['Renée Zellweger', 'Jerry Maguire', 'Dorothy Boyd']
] AS row
MATCH (p:Person {name: row[0]}), (m:Movie {title: row[1]})
MERGE (p)-[r:ACTED_IN]->(m)
SET r.role = row[2];

// [director, movie]
UNWIND [
  ['Lana Wachowski', 'The Matrix'], ['Lilly Wachowski', 'The Matrix'],
  ['Lana Wachowski', 'The Matrix Reloaded'], ['Lilly Wachowski', 'The Matrix Reloaded'],
  ['Chad Stahelski', 'John Wick'], ['Jan de Bont', 'Speed'], ['Taylor Hackford', "The Devil's Advocate"],
  ['Robert Zemeckis', 'Forrest Gump'], ['Robert Zemeckis', 'Cast Away'], ['Ron Howard', 'Apollo 13'],
  ['Frank Darabont', 'The Green Mile'], ['Tom Hanks', 'That Thing You Do!'],
  ['Nora Ephron', 'Sleepless in Seattle'], ['Rob Reiner', 'When Harry Met Sally'],
  ['Rob Reiner', 'A Few Good Men'], ['Tony Scott', 'Top Gun'], ['Cameron Crowe', 'Jerry Maguire']
] AS row
MATCH (p:Person {name: row[0]}), (m:Movie {title: row[1]})
MERGE (p)-[:DIRECTED]->(m);
