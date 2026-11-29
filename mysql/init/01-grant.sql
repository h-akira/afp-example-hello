-- With partial_revokes = ON (as on the platform), the image's own GRANT
-- escapes "_" in the database name and misses it; grant it again unescaped.
-- Change both names when you copy this sample.
GRANT ALL PRIVILEGES ON `hello`.* TO 'hello'@'%';
