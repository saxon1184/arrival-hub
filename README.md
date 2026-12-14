# Arrival Hub

A mobile-first noticeboard for people who just arrived in Australia.

- Switch the whole site between **English** and **हिंदी**. The language also switches the theme: cool harbour blue, or a warmer saffron and deep green.
- Browse housing, classifieds (cars included), and jobs. Search by words, suburb, and max price.
- Open the same search on Gumtree, Facebook Marketplace, Domain, and Seek.
- Read Australian slang and short practical guides (bond, TFN, Medicare, scams, getting around).
- Sign in with email or Google to post and manage your own listings. Looking stays free.

## This repository

[`supabase/schema.sql`](supabase/schema.sql) is the listings and profiles schema. Paste it into a new Supabase project's SQL editor if you create one.

A Supabase project could not be created from the connected accounts (Supabase is not connected). The working app — the one you can use and publish — runs with its own Postgres database and email/Google sign-in, not a separate Next.js deploy in this repo.

Example listings in the app are marked **Example**. They are not real rooms, cars, or jobs.
