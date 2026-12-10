---
id: bloomsbury-book
title: Bloomsbury Book
---

<style>
	.book-announce { display:flex; gap:28px; align-items:flex-start; background: rgba(28,43,92,0.06); border:1px solid rgba(28,43,92,0.15); border-radius:8px; padding:22px; margin:18px 0 26px; }
	.book-announce .book-cover img { width:220px; max-width:100%; height:auto; display:block; border-radius:4px; box-shadow:0 4px 14px rgba(0,0,0,0.18); }
	.book-announce .badge { display:inline-block; background:#7d9349; color:#ffffff !important; font-weight:700; font-size:0.85rem; letter-spacing:0.04em; text-transform:uppercase; padding:4px 10px; border-radius:999px; margin-bottom:10px; }
	.book-announce .book-title { font-size:1.6rem; font-weight:800; line-height:1.15; margin:0 0 4px; color:#1c2b5c; }
	.book-announce .book-sub { font-size:1.05rem; margin:0 0 12px; color:#1c2b5c; }
	.book-announce .book-authors { margin:0 0 6px; font-weight:600; }
	.book-announce .book-meta { margin:0 0 16px; font-size:0.92rem; opacity:0.85; }
	.book-announce .btn-preorder { display:inline-block; text-decoration:none; background:#1c2b5c; color:#ffffff !important; padding:10px 18px; border-radius:8px; font-weight:600; }
	.book-announce .btn-preorder:hover { background:#243a73; }
	.book-announce .btn-secondary { display:inline-block; text-decoration:none; margin-left:8px; padding:9px 17px; border-radius:8px; font-weight:600; border:1px solid #1c2b5c; color:#1c2b5c !important; }
	.book-announce .btn-secondary:hover { background:rgba(28,43,92,0.08); }
	@media (prefers-color-scheme: dark) { .book-announce .btn-secondary { border-color:#ffffff; color:#ffffff !important; } }
	@media (max-width:700px) { .book-announce { flex-direction:column; } .book-announce .book-cover img { width:180px; } }
	@media (prefers-color-scheme: dark) {
		.book-announce { background: rgba(28,43,92,0.45); }
		.book-announce .book-title, .book-announce .book-sub { color:#ffffff; }
	}
</style>

<div class="book-announce">
	<div class="book-cover">
		<a href="https://www.amazon.co.uk/Comparative-Judgement-Research-Methods-Bloomsbury/dp/1350590312" target="_blank" rel="noopener">
			<img src="../images/bloomsbury-book-cover.jpg" alt="Cover of Comparative Judgement: Research Methods by Ian Jones, Marie-Josée Bisson and Rowland Seymour (Bloomsbury)" />
		</a>
	</div>
	<div class="book-info">
		<span class="badge">Coming in 2027</span>
		<p class="book-title">Comparative Judgement</p>
		<p class="book-sub">Research Methods</p>
		<p class="book-authors">Ian Jones, Marie-Josée Bisson &amp; Rowland Seymour</p>
		<p class="book-meta">Bloomsbury Research Methods series, with the National Centre for Research Methods (NCRM)<br />Hardback · 144 pages · Published 19 August 2027 · ISBN 9781350590311</p>
		<p>A practical guide to comparative judgement for new and experienced researchers. Drawing on case studies from education, political geography, linguistics and beyond, it covers designing studies, choosing platforms and software, and collecting and analysing data. It then turns to the harder questions of validating, interpreting and reporting results.</p>
		<p>Comparative judgement is gaining ground across the social sciences as a way to tackle difficult measurement problems. It builds on people's remarkable consistency when comparing one thing with another, and so it can answer research questions that other approaches cannot reach.</p>
		<a class="btn-preorder" href="https://www.amazon.co.uk/Comparative-Judgement-Research-Methods-Bloomsbury/dp/1350590312" target="_blank" rel="noopener">Pre-order from Amazon</a>
		<a class="btn-secondary" href="https://www.waterstones.com/book/comparative-judgement/ian-jones/marie-josee-bisson/9781350590311" target="_blank" rel="noopener">View at Waterstones</a>
	</div>
</div>

## Analysing comparative judgement data

Free R code for analysing comparative judgement decision data, with example data to practise on, is available on our [R code for analysing decision data](r-scripts.html) page. It turns decisions exported from No More Marking or the Moodle comparative judgement plugin into scores for each object, and reports how reliable those scores are.
