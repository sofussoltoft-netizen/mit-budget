# Mit budget

Privat budget med login. Siden ligger på GitHub Pages, og tallene ligger i Supabase.

- `index.html`: selve siden
- `config.js`: Supabase-projektets adresse og offentlige (publishable) nøgle
- `setup.sql`: tabel og adgangsregler, køres én gang i Supabase
- `supabase-2.119.2.js`: Supabases bibliotek, uændret fra npm

Tallene ligger aldrig i dette repo. Adgangsreglerne i `setup.sql` sørger for, at man kun kan læse og ændre sine egne poster.
