# Celestial Bodies Database

A PostgreSQL database that models galaxies, stars, planets and moons.
Built as part of the freeCodeCamp Relational Database course.

## Tables
- `galaxy`: galaxies and their distance from Earth
- `star`: stars, each linked to a galaxy
- `planet`: planets, each linked to a star
- `moon`: moons, each linked to a planet
- `star_galaxy`: links stars and galaxies

The full database is in `universe.sql`.
