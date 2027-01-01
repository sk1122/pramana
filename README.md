# Pramana

The findings are published at **[pramana.satyam.fyi](https://pramana.satyam.fyi)**. Provisions the Constitution's replay does not reach, and why, are listed in [docs/cannot-replay.md](docs/cannot-replay.md).

Indian law in Lean 4, so that a proof checker can check what the law says about itself. The goal is the Constitution
and every central Act. The design follows [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law) (CC0): one
generic kernel written by hand, and every text generated as data from its official source.

What is modelled, and how deeply:

| Text | Source | What is proved |
|---|---|---|
| The Constitution of India (471 articles in force, 35 omitted; 12 Schedules) | Legislative Department, English edition as on 10 September 2026 | every article, clause, Schedule paragraph and sub-paragraph indexed; the articles read from the body agree with the official contents list; every reference inside it resolves or has a proved status (861 as written, 4 under a recorded reading, 10 cite omitted articles, 2 depend on the State); 335 references from 125 Acts resolve as written, 1 cites the wrong level |
| BNS, BNSS, BSA (2023) | Gazette of India | sections, sub-sections, every reference; numbering; faults; amendment trail; citations of the repealed IPC, CrPC and Evidence Act in other Acts |
| 452 other central Acts | lexifina/india-law (a copy of India Code) | sections and sub-section paths indexed; 33,068 references resolve; nothing about what the provisions mean |

So: all central Acts are indexed and their cross-references checked, but only the three criminal codes and the
Constitution's structure are modelled beyond that. Punishments, definitions and conditions are modelled for BNS
Chapter XVII only.

A finding about the law is reported only once it has been checked against the official text: the Gazette, the
Legislative Department's Constitution, or India Code's own PDF. What fails to resolve in a model loaded from a copy is
a list to check, not a finding (see "Findings in the law itself").

| Act | No. | Gazette | Chapters | Sections | Subdivisions |
|---|---|---|---:|---:|---:|
| Bharatiya Nyaya Sanhita, 2023 (BNS) | 45 of 2023 | CG-DL-E-25122023-250883 | 20 | 358 | 1,258 |
| Bharatiya Nagarik Suraksha Sanhita, 2023 (BNSS) | 46 of 2023 | CG-DL-E-25122023-250884 | 39 | 531 | 2,216 |
| Bharatiya Sakshya Adhiniyam, 2023 (BSA) | 47 of 2023 | CG-DL-E-25122023-250882 | 12 | 170 | 593 |

The Acts' Schedules are not parsed yet. These include the BNSS's First Schedule, which classifies every offence.

## Build

```
./tools/build.sh        # three Acts: about 31 s clean on a 10-core Mac (6 s Python, 25 s Lean)
                        # with all 455 central Acts and the Constitution: 14 s Python, 124 s Lean on the Mac mini (3,202 jobs)
```

To add an Act, add a line to `data/acts.tsv`. Nothing else changes: the parser, the reference reader, the checks and
the generator are the same for every Act printed in the Gazette.

| Step | Tool |
|---|---|
| Parse each Gazette PDF by word position: body column vs margin notes, numbering runs, provisos, Explanations, Exceptions, Illustrations | `tools/parse_gazette.py`, `tools/parse_all.sh` |
| Read every cross-reference and resolve it against every parsed Act | `tools/refs.py` |
| Fixed checks: numbering, words run together, repeated words, repealed Acts named, references | `tools/check.py` |
| Check the readings' quotes word for word | `tools/verify_quotes.py` |
| Test the Gazette parser | `tests/` |
| Generate Lean | `tools/gen_lean.py` |
| Prove | `lake build` (Lean 4.36, core only; no `sorry`, `native_decide` or axioms) |

## Layout and speed

```
IndiaLaw/Kernel.lean            hand-written: Loc (Act, section, path), ActIndex, Ref, Rule, Punishment, Fault
IndiaLaw/<Act>/Index.lean       paths only: the only thing reference proofs look at
IndiaLaw/<Act>/Text/Ch<N>.lean  the words, per chapter; imported only by quote checks
IndiaLaw/<Act>/Refs/Ch<N>.lean  one chapter's references and the theorem that each resolves (64 modules)
IndiaLaw/<Act>.lean             numbering theorems for the Act
IndiaLaw/Index.lean             all Acts together: the target of every reference
IndiaLaw/Faults.lean            faults from fixed checks; wrong-level references proved
IndiaLaw/Reading/*.lean         readings of chapters (rules, aggravations, faults) and theorems about them
IndiaLaw/Stale/Concordance.lean repealed codes -> 2023 codes: section and chapter successors, proved to exist
IndiaLaw/Stale/Cites<N>.lean    citations of the repealed codes in other Acts, ~100 a module, proved live or dead
IndiaLaw/Stale.lean             the dead citations as faults
```

Lean checks proofs on the CPU, one declaration at a time, so a GPU does not help. Speed comes from three things:
- **Parallel modules.** `lake` builds independent modules on every core, and no reference module takes more than 2 s.
- **Keeping text out of proofs.** The kernel decodes long UTF-8 text slowly: one search-based quote theorem once
  took 962 s. Proofs therefore use only the path index. Quotes are checked either as `text == pre ++ quote ++ post`,
  which is cheap, or in Python.
- **Small indexes.** Each reference is checked against a list of paths, not against sections that carry their text.

## What is proved

For each Act (`IndiaLaw.<Act>`):
- `numbered`, `section_count`: sections run 1..n in order.
- `subsections_unbroken`: in every section, the top-level sub-sections (or numbered definitions) run (1), (2), ...
  with none skipped or repeated.

References (`IndiaLaw.<Act>.Refs.Ch<N>.ch<N>_resolve`): every one of the **1,624** references within or between the
three Acts names a provision that exists. That is 1,297 internal references and 327 between Acts: BNSS→BNS 267,
BSA→BNS 37, BNSS→BSA 16, BNS→BNSS 6, BSA→BNSS 1. Another 38 point to Acts not modelled (the Constitution, General
Clauses Act, IT Act and others) and are recorded but not checked.

Correction (2026-12-09): earlier builds proved 13 references against the wrong Act. The reader took an Act's name only
if every word was capitalised, so "sections 4, 6, 8 or section 10 of the Protection of Children from Sexual Offences
Act, 2012" (BNSS ss.193(2), 366(2), 397) and "section 17 of the Employees' Provident Funds and Miscellaneous
Provisions Act, 1952" (BNS s.316, Explanation 1) were read as the citing Act's own sections, which happen to exist.
They are now external references.

## Faults found

| Act, section | Family | Fault | Basis |
|---|---|---|---|
| BNSS 286(f) | reference | "clause (i), clause (ii) or clause (iii) of sub-section (1) of section 283": s.283(1) has no clauses (i)-(iii); they are sub-clauses of clause (b) | proved (`wrong_level_0..2`) |
| BNSS 34(1)(e) | wording | "331or 332": missing space, as printed in the Gazette | mechanical |
| BNS 319(1) | wording | "substituting one person for **or** another" | reading |
| BNS 331(5) | wording | "either description **or** a term" should read "for a term" | reading |
| BNS 303(2) proviso | wording | no subject, and "shall" twice | reading |
| BNS 324(3) | logic | every mischief "causes loss or damage to any property", so s.324(2) can never govern | reading |
| BNS 304(2) | logic | a repeat snatching conviction carries at most 3 years; repeat theft carries 1-5 years (`ceiling_violations`) | proved from the reading |
| BNS 314 | logic | the 6-month minimum for misappropriation is higher than the minimum for its aggravated forms, ss.315 and 316(2), (5) (`floor_violations`) | proved from the reading |

"Proved from the reading" means Lean proves the result from the punishments and aggravation pairs in
`data/readings/bns-ch17.json`. Those are a reading by Claude that quotes its words and has not yet had a second reading.

## Citations of the repealed codes in other Acts

The Indian Penal Code, the Code of Criminal Procedure, 1973 and the Indian Evidence Act were repealed from 1 July 2024,
but the Acts that cite them were not amended. General Clauses Act s.8 reads such a citation as one of the provision
that replaced it, so a citation works only if there is one. The check reads the other central Acts from
[lexifina/india-law](https://github.com/lexifina/india-law) (India Code consolidated texts, mostly "as on" 2026; CC0
tools, Act texts reused under Copyright Act s.52(1)(q)(ii)).

| Step | Tool | Data |
|---|---|---|
| Fetch the other Acts (455, shallow, ~100 MB) | `tools/fetch_indialaw.sh` | `src/india-law/central/acts` |
| Split the repealed codes into sections | `tools/parse_old.sh`, `tools/parse_indiacode.py` | India Code PDFs; the IPC's 2013-2018 sections from an unofficial 2021 consolidation (civictech-India) |
| Read each citation and the designators just before it | `tools/stale_refs.py` | `build/stale/citations.json` |
| Propose successors by text similarity (TF-IDF) | `tools/concord.py` | `build/stale/candidates.json` |
| Join citations to successors | `tools/concordance.py` | `data/concordance/checked.tsv`, `chapters.tsv` (read by hand) |
| Prove | `tools/gen_stale_lean.py` | `IndiaLaw/Stale/` |

Found: **911 citations in 228 central Acts** (state amendments left out). Between them they cite 685 sections and 113 chapters
of the three codes, name a whole code 419 times, and cite 18 sections of the Code of Criminal Procedure, 1898. The
concordance has 181 rows: 159 from a clear text match and 22 read by hand. 5 rows name no successor.

Proved (`IndiaLaw.Stale`): every successor named exists in the BNS, BNSS or BSA (`successors_exist`,
`chapters_exist`); every cited section existed in its code (`known`); every citation is live or dead (`classified`);
and exactly these are dead (`dead`):

| Act, section | Cites | Why it is dead |
|---|---|---|
| Mental Healthcare Act 2017, s.115 | IPC s.309 | The BNS has no general offence of attempting suicide; s.226 covers only an attempt made to compel or restrain a public servant. The protection now overrides nothing, and does not mention s.226 |
| Mental Healthcare Act 2017, s.2(l)(i) | CrPC s.2(k) | "Magistrate" means a Metropolitan Magistrate in a "metropolitan area"; the BNSS has neither |
| Immoral Traffic (Prevention) Act 1956, s.22A | CrPC s.16(1) | Courts of Metropolitan Magistrates: abolished by the BNSS |
| Legal Metrology Act 2009, s.51 | CrPC s.153 | Police inspection of weights and measures: no such power in the BNSS |
| Railways Act 1989, s.188(2) | IPC s.161 | Already dead when enacted: IPC s.161 was repealed by the Prevention of Corruption Act 1988 (in force 9 September 1988) |

Whether a provision has a successor is a reading recorded in `data/concordance/checked.tsv`, not a theorem; the
theorems prove what follows from it.

All five were checked on 2026-12-08 against later amending law (`data/concordance/dead-verified.tsv`): the amending
Acts of 2024-2026 that india-law holds, the Jan Vishwas (Amendment of Provisions) Act, 2026 (Act 8 of 2026, which
amends the Railways and Legal Metrology Acts in other sections), and the Monsoon Session 2026. None amends these
provisions, so all five are still dead. The Winter Session 2026 was not checked.

## All central Acts

`tools/load_corpus.py` loads every central Act in lexifina/india-law (452 Acts, one Markdown file per section; the
three Bharatiya Acts come from the Gazette instead) into the same JSON, with section numbers as strings ("10A").
The same reference reader and checks run over all 455 Acts, and `tools/gen_corpus_lean.py` writes
`IndiaLaw/Corpus/A/<Act>.lean` (index) and `IndiaLaw/Corpus/R/<Act>.lean` (references) against
`IndiaLaw/CorpusKernel.lean`.

| | |
|---|---|
| Acts, sections, subdivisions | 455, 20,588, 102,379 |
| References read | 46,913 (breakdown from the build before the 2026-12-09 parser fix: 33,871 within an Act, 957 between modelled Acts, 3,055 to Acts not in india-law (or not sections: amending text, regulations, Schedules), 8,178 "this section", 787 to chapters) |
| Proved to resolve, reading the words as written | **33,068** (`ok<N>_resolve`) |
| Proved to resolve under a looser reading | 274 (`loose_resolve`): a wrong level word, "(I)" for "(1)", a section cited earlier in the provision, "the said sub-section (4)" |
| Unresolved in the model | 582 (`unresolved_in_model`); 54 cite a section the model of the cited Act lacks. Not findings: see below |
| Sections whose sub-sections skip or repeat a number | 197 (`gaps`), mostly sub-sections omitted by amendment |
| Left out | 153 references in 12 amending and repealing Acts, which cite the Acts they amend |

How the noise was cut (2026-12-09): the unresolved count fell from 1,336 to 633, then to 582 once the shared
clause parser stopped reading a cited label at the start of a line ("(d), (e) and (f) of ...", "(7) of paragraph 2")
as a new clause. Causes fixed: clauses after a proviso
or Explanation that continue the sub-section's run were filed under the proviso; "(l)" and "(I)" printed for "(1)";
amending text inside ordinary Acts ("in section 1, for sub-sections (2), (3) and (4) ... shall be substituted"); Act
names with commas; roman ranges ("(i) to (v)"); clauses of regulations, rules and Schedules; citations of a section
beyond the Act's last one, which must be of another Act. Each looser reading is recorded in `how`.

The 582 unresolved references are not findings about the law. The model is loaded from lexifina/india-law, a copy of
India Code that drops or merges sections (a section printed "22B.Conveyance", with no space, is merged into the one
before it), and the reader still misses context. A reference becomes a finding only when the official text has been
fetched and checked; those are proved in `IndiaLaw/Findings` and listed below. The wording check's 23 slips
(`build/corpus-faults.json`, such as "51and 52" in Income-tax Act, 2025 s.34(1)) are likewise unchecked against the
Gazette.

## The Constitution

`tools/load_constitution.py` reads the Legislative Department's English edition, "The Constitution of India 2026" (as
on 10 September 2026; `sources/constitution/coi-2026-en.pdf`, sha256 `c2e0f5f7...2608`, from legislative.gov.in). India
Code's copy is from 2009 and lacks the 101st to 106th Amendments, so it is not used.

Each page is cleaned of its running head, page number and footnotes; footnotes are kept per article as its amendment
history. Articles are split at their headings in order, and each is split into clauses with the same rules as the
Acts. `tools/const_refs.py` reads every reference: "clause (2) of article 29", "sub-clause (g) of clause (1) of article
19", "articles 268 to 279", "clauses (4) and (7) thereof", "sub-clauses (a) to (f)" (of the clause the words are in),
"entry 2A of List I", "paragraph 20 of the Sixth Schedule", "Part IXA". In an Act, only citations followed by "of the
Constitution" are read, since Acts also cite articles of treaties.

| | |
|---|---|
| Articles in force | 471, with 2,069 clause paths; `body_agrees_with_contents` proves the articles read from the body are exactly those in the official contents list, in order |
| Omitted articles | 35 (31, 31D, 238, 314, 329A, 379-391, ...) |
| Seventh Schedule | List I 98 entries in force (3 omitted), List II 59 (7 omitted), List III 52 |
| Other Schedules | numbered items of the Second to Twelfth (the Ninth's 285 Acts, the Tenth's paragraphs, ...) |
| Schedule paragraphs | the Second, Fifth, Sixth and Tenth Schedules' paragraphs split into sub-paragraphs and clauses (272 paths), with the same rules as articles |
| References inside the Constitution | 901 read, from articles and from Schedules: "sub-paragraph (1) of paragraph 14 of this Schedule", "clauses (c), (d), (e) and (f) of this sub-paragraph", "sub-paragraphs (1), (6), sub-paragraph (6A) ... and sub-paragraph (7) of paragraph 2" (the whole run belongs to paragraph 2). 865 resolve as written (`IndiaLaw.Constitution.Refs`); 4 under a recorded reading (art. 35(a)(ii); three clauses in Sixth Schedule 4(5)(iii) that mean clauses of sub-paragraph (4), which the unit above names); 10 cite an omitted article; 3 ranges run over omitted articles; 2 resolve only in some States (below) |
| References from Acts | 335 from 125 Acts resolve as written; 1 cites the wrong level (below) |
| Amendments made but not in force | 12, read from the footnotes (`IndiaLaw.Constitution.Pending`) |

Citations of omitted articles (`IndiaLaw.Constitution.Omitted`, proved: the citing article is in force, the cited
one is printed as omitted). Whether each is a fault is a reading, in `data/constitution/omitted-citations.tsv`:

| Citing | Cites | Reading |
|---|---|---|
| 323B(2)(f) | art. 329A | **dangling**: "excluding the matters referred to in article 329 and article 329A". 323B came in with the 42nd Amendment (1977) while 329A stood; the 44th Amendment omitted 329A from 20 June 1979 and left this citation |
| 370(1)(a) | art. 238 | inoperative: "the provisions of article 238 shall not apply in relation to the State of Jammu and Kashmir" is still printed, but C.O. 273 (Appendix III) declares that from 6 August 2019 "all clauses of the said article 370 shall cease to be operative", except a substituted text that does not cite art. 238. (Earlier builds called this dangling; that was wrong.) |
| 312A(3)(b), (4) | art. 314 | historical: "article 314 as originally enacted" |
| 372(3) Expl. IV, 392(3), 394 | arts. 382, 391, 379, 380, 388 | spent: transitional and commencement provisions of 1949-56 |

The Sixth Schedule applies to Assam, Meghalaya, Tripura and Mizoram, and some of its text applies only in some of
them. The official text prints that text in footnotes ("Paragraph 9 has been amended in its application to the States
of Tripura and Mizoram ... so as to insert the following sub-paragraph"). Paragraphs 3A and 3B (Assam) run over two
whole pages of footnote, marked "(Foot-note Continue)"; the loader keeps them out of the body.
`data/constitution/sixth-schedule-applications.tsv` lists those paths and their States, quoting each footnote, and
`IndiaLaw.Constitution.SixthScheduleStates` proves where each reference to them resolves.

The official text also prints one label twice: Sixth Schedule paragraph 4(5)(iii) runs (a), (b), (c), (a), where (d)
is meant (`para4_5_iii_labels`).

The First and Fourth Schedules' tables (`IndiaLaw.Constitution.Tables`): 28 States numbered 1 to 28; Union
territories numbered 1, 2, 3, 4, 6, 7, 8, 9, since the Dadra and Nagar Haveli and Daman and Diu (Merger of Union territories)
Act, 2019 (44 of 2019) put one entry 4 in place of entries 4 and 5 (w.e.f. 19 December 2019), entry 5 is printed as
omitted, and the entries after it were not renumbered; 31 rows of seats in the Council of States. Proved: the seats add up to the
printed total, 233; that is within article 80(1)(b)'s "not more than two hundred and thirty-eight", and 245 with the
twelve nominated members; every row names a State or Union territory of the First Schedule; every State has seats;
the Union territories with seats are Delhi, Puducherry and Jammu and Kashmir.

The same module checks the names in the articles: 74 uses of "the State of X" or "the Union territory of X" name an
entry of the First Schedule. The rest have a reading in `data/constitution/names-outside-first-schedule.tsv`.
Articles 152 and 308 still define "State" to exclude "the State of Jammu and Kashmir", which is now a Union territory;
C.O. 273 applies the whole Constitution to it "notwithstanding anything contrary contained in article 152 or article
308". Article 279A(4)(g) lists Jammu and Kashmir among "the States" for the GST Council's special provisions; article
366(26B) makes "State" in article 279A include a Union territory with a Legislature, so the words still resolve.
Article 371G's "Union territory of Mizoram" is historical.

Reading these tables found a bug in the article loader: it dropped short indented lines as headings even in the
middle of a sentence. Nineteen articles had words missing, 2,424 characters in all, among them article 279A(4)(g)'s
list of States and parts of articles 243I, 334, 348, 361B, 366 and 371D. A line now counts as a heading only if the
line before it ends a sentence.

Not yet read: the Second Schedule's omitted Part B, the Seventh Schedule entries' own internal structure, the Ninth
Schedule's Acts, and the Appendices.

## Findings in the law itself

Each is checked against the official text and proved in Lean from the data read from it.

| Where | Finding | Proof |
|---|---|---|
| Constitution, art. 323B(2)(f) | Cites art. 329A, omitted in 1979 | `IndiaLaw.Constitution.Omitted` |
| Constitution, Sixth Schedule para. 20BA | Applies only in Assam (inserted for Assam by Act 42 of 1995) and cites "sub-paragraph (3) of paragraph 9", which exists only in Tripura and Mizoram (inserted for them by Act 67 of 1988). The same list in 20BB, which applies in Tripura and Mizoram, is right. The 1995 Act's own Gazette text was not found, so this rests on the consolidated text | `IndiaLaw.Constitution.SixthScheduleStates.dangling_resolve_nowhere`; evidence in `data/findings/sixth-schedule-20ba-9-3.md` |
| Company Secretaries Act, 1980, ss.2(1)(j), 39(2)(p), (pa) | Cite ss.20A and 20B, which s.88 of Act 12 of 2022 inserts but which have not been brought into force: S.O. 2184(E) of 10 May 2022 commenced ss.74 and 104 (the citing words) but not s.88 | `IndiaLaw.Findings.CompanySecretaries`; evidence in `data/findings/` |
| Disaster Management Act, 2005, s.41A(6), Explanation | "clause (c) of article 243Q": art. 243Q has no clause (c); the clause meant is 243Q(1)(c) | `IndiaLaw.Constitution.Acts.DisasterManagementAct2005.wrong_level_0` |
| BNSS s.286(f) | wrong level, see "Faults found" | `wrong_level_0..2` |

The Company Secretaries finding takes S.O. 2184(E) as the only commencement notice; no later one was found, and
India Code's text of 12 August 2026 still has no Chapter IVA.

## Limits

A theorem proves a statement about the text as parsed. Where a reference resolves only under a looser reading, the
build says so in the module's doc comment and in `build/refs.json` (`how`). There are three wrong-level references
and two where the Act is inferred from context (BSA s.108, Illustration (c), which cites BNS s.122). Tables, such as
the BNSS s.359 compounding table, are flattened into text.

For citations of the repealed codes: successors are checked at the level of the section (sub-section paths are
checked only for definitions, such as CrPC s.2(u) -> BNSS s.2(1)(v)). India Code's consolidated texts are not
official copies and may lag behind amendments, so a dead citation should be confirmed against the latest amending
Acts. Citations of the 1898 Code are counted but not mapped. A chain reader only takes designators directly before
the code's name, so a citation worded another way ("the said Code, section 309") is missed.

## Licence

Our own work here (the Lean kernel and proofs, the tools, the hand-made readings in `data/`, and the site) is
dedicated to the public domain under [CC0 1.0](LICENSE). The texts of the law that the model is generated from are
official texts of the Government of India. Section 52(1)(q) of the Copyright Act, 1957 permits reproducing matter
published in the Official Gazette, and an Act of a Legislature when it is published together with commentary or other
original matter, as it is here. CC0 does not extend to those texts. The central Acts come through [lexifina/india-law](https://github.com/lexifina/india-law), also CC0.
