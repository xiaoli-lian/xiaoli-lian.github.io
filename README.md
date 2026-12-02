# xiaoli-lian.github.io

Personal academic homepage of **Xiaoli Lian (连小利)**, Assistant Professor, School of Computer Science and Engineering, Beihang University.

**Live site:** https://xiaoli-lian.github.io/

## Site structure

```
/                       Homepage: bio, research overview, selected publications
/research/              Research interests (4 areas)
/publications/          Full publication list (39 papers, 2014–2026)
assets/                 CSS, profile photo, favicon
robots.txt
sitemap.xml             Covers /, /research/, /publications/
<key>.txt               IndexNow verification key
scripts/indexnow.sh     Submit sitemap URLs to Bing/IndexNow after each deploy
```

## After each update

```bash
# 1. commit and push to main
git add -A && git commit -m "Update content" && git push

# 2. submit to Bing IndexNow (waits ~30 s for sitemap fetch)
bash scripts/indexnow.sh
```

## Bing Webmaster Tools checklist

1. Confirm only **one** site entry exists for `https://xiaoli-lian.github.io/` with verification code `C02AC01787A259D039D07F0C7AC5E7DB`
2. Manually submit `sitemap.xml` via the Sitemaps panel
3. Use "URL Inspection → Request Indexing" for `/`, `/research/`, `/publications/`
