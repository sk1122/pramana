# Provisions the replay does not reach, and why

The replay (`IndiaLaw/Replay1950.lean`) proves for each provision that the 1950 text, changed by each Act in date
order, gives the official print's text today. Provisions are taken back by the Acts themselves (`amend_undo.py`), by
the print's footnotes (`footnote_undo.py`), or by steps read by hand from the Acts (`manual_replay.py`, data in
`data/constitution/replay-manual.json`; each step names its Act, section, date and where its words were read).

Witnesses for 1950:
- the Wikisource transcription of the signed original;
- two scans of the 1949 Government of India Press print (`build/ocr1949`, `build/ocr1949b`; "scan 1" and "scan 2"
  below, with page numbers in each scan).

A transcription slip is corrected only where both scans read otherwise.

## A. The print differs from the law, and no instrument explains it

In each case below, the 1950 words are in the transcription and in both scans, and no Amendment Act or other Act in
our sources changes them. The print's text today differs from them all the same. These are differences in the
official print, so each is a finding to check against the Gazette before reporting.

| Provision | Print today | 1950 (transcription and both scans) | Note |
|---|---|---|---|
| Art. 64 | "ex officio Chairman of the Council of the States" | "Council of States" (scan 1 p. 54) | No Act touches the words. |
| Art. 108(1) | "unless the Bill has elapsed by reason of a dissolution" | "has lapsed" (scan 1 p. 71, scan 2 p. 63) | No Act touches the words. |
| Art. 284 | "public account of State, as the case may be." | "public account of the State" (scan 1 p. 162) | Also ";" after (a) where 1950 has ",". |
| Art. 221(2) proviso | "his rights in respect to leave" | "in respect of leave" | The 54th Amendment, s. 3 substituted only clause (1). |
| Art. 168(1)(a) | "Uttar Pradesh" | "the United Provinces" | No note in the print, and no instrument in our sources. The other changes to 168 come from State Acts the print notes. |
| Art. 371, heading | "States of *** Maharashtra and Gujarat" | (Act text, below) | See below. |
| Sch. 7, List I, entry 70 | "Union Public Service; All-India Services;" | "Union public services; all-India services;" (scan 1 p. 267, scan 2 p. 257) | No Act touches the entry. |
| Sch. 7, List I, entry 75 | "Comptroller and Auditor-General of India." | "Comptroller and Auditor-General." (scan 1 p. 268, scan 2 p. 258) | No Act touches the entry. |
| Sch. 7, List I, entry 94 | "Inquires, surveys and statistics" | "Inquiries" (scan 1 p. 269, scan 2 p. 259) | No Act touches the entry. |
| Sch. 7, List II, entry 5 | "improvement trusts, districts boards," | "district boards" (scan 1 p. 270, scan 2 p. 260) | No Act touches the entry. |

**Marginal headings (12 articles).** The 1950 headings are the side notes of the signed original, from the
Wikisource transcription. They are paired with their articles page by page by `tools/heading_1950.py`, and confirmed
by both 1949 scans wherever the OCR of the side note is legible. No Act or other instrument in our sources changed
these headings, yet today's print reads otherwise:

| Art. | 1950 | Print today |
|---|---|---|
| 87 | Special address by the President at the commencement of every session | Special address by the President |
| 176 | Special address by the Governor at the commencement of every session | Special address by the Governor |
| 124 | Establishment and constitution of Supreme Court | … of the Supreme Court |
| 132, 133, 134 | Appellate jurisdiction of Supreme Court … | Appellate jurisdiction of the Supreme Court … |
| 140 | Ancillary powers of Supreme Court | Ancillary powers of the Supreme Court |
| 142 | Enforcement of decrees and orders of Supreme Court … | … of the Supreme Court … |
| 143 | Power of President to consult Supreme Court | Power of the President to consult the Supreme Court |
| 172 | Duration of State Legislature | Duration of State Legislatures |
| 181 | The Speaker and the Deputy Speaker not to preside … | The Speaker or the Deputy Speaker not to preside … |
| 241 | High Courts for States in Part C of the First Schedule | High Courts for Union territories |

Article 241 shows how this was missed. The 7th Amendment changed its clauses ("Article 241.—(a) In clause (1), for
'State specified in Part C …'"), never its heading. Before this pass, the replay gave the 1950 text today's heading.

Seventeen other articles had no 1950 heading in the replay at all, because their 1950 words came from the transcription
without side notes. They now start from their 1950 side note, and the Act that substituted the article whole carries
the heading change: 33, 45, 81, 82, 85, 150, 170, 174, 220, 224, 230, 231, 239, 270, 298, 305 and 338.

**Article 371, heading.** The heading's history comes from the Acts, not from the 1950 words:
- The 7th Amendment, s. 22 substituted the article with the heading "Special provision with respect to the States of
  Andhra Pradesh, Punjab and Bombay".
- The 32nd Amendment, s. 2 omitted "Andhra Pradesh,".
- The Bombay Reorganisation Act, 1960, s. 85 changed only clause (2).
- The Punjab Reorganisation Act, 1966, s. 26 changed only clause (1).

No instrument in our sources turns "Punjab and Bombay" into "Maharashtra and Gujarat", yet that is what the print's
heading reads.

## B. The print differs from the amending Act

- **Third Schedule, Form IV (oath of a Member of Parliament).** The official PDF (`coi-2026-en.pdf`, page 301, print
  p. 270) prints "bear true faith and / solemnly affirm / faith and allegiance". Read with the stacked "swear in the
  name of God / solemnly affirm" layout, "faith and" is printed twice. The 1950 form and the 16th Amendment, s. 5
  have it once. `S3_IV` is refused.
- **First Schedule, entry 16 (Haryana).** The print reads "but excluding the territories specified in clause (v) of
  sub-section (1) of section 4 of that Act" (official PDF page 289, print p. 258; coi.txt:11345). The Haryana and
  Uttar Pradesh (Alteration of Boundaries) Act, 1979, s. 5 substituted the entry with "clause (b)". Its section 4(1)
  has only clauses (a) and (b), so "(v)" points at nothing. `S1_I_16` is refused.

- **Art. 239AA(2)(bc).** The print reads "(including the numbers of seats reserved for women" (coi.txt:5502). The
  Gazette image of the 106th Amendment (page 2) reads "number".
- **Art. 370(3) proviso.** The print reads "the recommendation of the clause (2) of Legislative Assembly of the
  State". C.O. 272 (the print's Appendix II, coi.txt line 15786) says the expression shall read "Legislative Assembly
  of the State".
- **Art. 217(1).** The print matches neither the 99th Amendment as enacted nor the text before it (official PDF
  page 130, print p. 99). It reads "…under his hand and seal [on the recommendation of the National Judicial
  Appointments Commission referred to in article 124A], and the Governor of the State, and, in the case of
  appointment of a Judge other than the Chief Justice, the Chief Justice of the High Court, shall hold office…".
  - The 99th Amendment, s. 6 (Gazette) substitutes the whole portion "beginning with the words 'after consultation',
    and ending with the words 'the High Court'". The print's own note 4 quotes that whole portion as the words
    replaced.
  - The print replaces only "after consultation with the Chief Justice of India" and keeps the rest of the
    replaced words after its bracket.
  - The 99th Amendment was struck down in Supreme Court Advocates-on-Record Assn. v. Union of India (16-10-2015).
    The print still carries its words here and in articles 124, 124A–124C, 127, 128, 222, 224, 224A and 231, each
    with a note that it was struck down. Those articles replay to the print as it stands; 217 cannot, because the
    print matches neither text.

## B2. The Acts' own instructions do not fit in date order (replayed, with the step moved)

- **Fourth Schedule, Pondicherry's seat.** The 14th Amendment, s. 6 came into force when the Act was made, on
  28-12-1962. It says: after entry 20, insert "21. Pondicherry ....1"; and for "225", put "226".
  - On 28-12-1962 the table had 19 entries and a total of 224.
  - Entry 20 and the figure 225 came in only on 1-12-1963. That is the appointed day of the State of Nagaland Act,
    1962, s. 6(b) (enacted 4-9-1962; G.S.R. 1735 of 30-10-1963), which inserted "16. Nagaland 1", renumbered 16–19 as
    17–20, and put 225 for 224.
  - In strict date order, each Act finds a figure other than the one it names:
    - the 14th finds 224, not 225;
    - Nagaland then finds 226, not 224;
    - the Punjab Reorganisation Act, 1966 finds 225, not 226.
  - With Nagaland first, every Act from 1956 to 2026 fits. The printed Total also equals the sum of the seats at every
    date (simulated Act by Act).

  `S4_TABLE` replays the 14th's step at 1-12-1963, right after Nagaland's, and says so in its source. The Nagaland
  Act's words are Indian Kanoon's copy, not yet checked against the Gazette.
## C. The history runs through Acts whose amending words we do not hold

- **Sixth Schedule, paragraph 20.** Every change can be read except one.
  - The words the print's notes give cover the 49th Amendment, s. 4 (Gazette), the State of Mizoram Act, 1986,
    s. 39(f)(iv) (Indian Kanoon's copy as enacted) and the Assam notification of 14-10-1976 (for "The Mikir Hills
    District"). The Meghalaya notification of 14-6-1973 is read against the North-Eastern Areas (Reorganisation)
    Act, 1971's table ("The United Khasi-Jaintia Hills District", "The Jowai District").
  - The gap: the Mizoram District Councils (Miscellaneous Provisions) Order, 1972 inserted Part III's entries 1 to
    3. The Sixth Schedule to the Constitution (Amendment) Act, 1988, s. 2 later substituted "serial numbers 2 and 3
    and the entries relating thereto". Neither the Order nor the 1988 Act is in our sources, and the print does not
    quote the entries the 1988 Act replaced. So the words of entries 2 and 3 from 1972 to 1988 are not known here.
  - Today's text also needs the table's centred headings (TABLE, PART I, PART II, PART IIA), which the extraction
    drops.
  - Paragraph 18 was omitted by the North-Eastern Areas (Reorganisation) Act, 1971; only stars remain in the print.

## D. Not yet read by hand (remaining work, not a finding)

- **First to Fourth Schedules: what is not an item.**
  - Omitted entries are not items. In the First Schedule these are Jammu and Kashmir, and Union territory entry 5
    (Goa, Daman and Diu, later Daman and Diu, merged in 2019). Of the Second Schedule, paragraphs 5 and 6 (Part B,
    omitted by the 7th Amendment) are not items either.
  - The Second Schedule's Part headings are not items, so the 7th Amendment's changes to them are not replayed.
  - The Goa, Daman and Diu Reorganisation Act, 1987, s. 5 is not in our sources (Indian Kanoon's copies print the
    section number with no text). Entry 24 (Goa) is replayed in the print's words.
  - Clauses (a) and (c) of the Acquired Territories (Merger) Act, 1960, s. 4 are not in the print, and neither are
    clauses (a), (c) and (d) of the Ninth Amendment, s. 3. They cover Assam, West Bengal and the Union territory of
    Tripura, and the print shows only the Punjab clauses, in force 17-1-1961.
    - The appointed day for the Acquired Territories Act (G.S.R. 74 of 14-1-1961) is given for Part II of its First
      Schedule, which is Punjab.
    - The 100th Amendment's words "notwithstanding anything contained in clause (a)/(c)/(d) of section 3 of the
      Constitution (Ninth Amendment) Act, 1960" agree that those clauses never took effect.
  - **Print notes:**
    - The First Schedule's note gives the State of Arunachal Pradesh Act, 1986, s. 4 two dates: 20-2-1987 for the
      State entry and 15-4-1987 for the Union territory entry. The replay uses 20-2-1987, the Act's appointed day
      (S.O. 74(E) of 11-2-1987).
    - The merger of Dadra and Nagar Haveli with Daman and Diu is dated 26-1-2020, as the print's note at
      article 240 gives it. The First Schedule's note says 19-12-2019.
    - These are notes, not text, so neither is a finding.
  - **Act citations.** India Code's copies print "(24 of 1968)" and similar after the short titles inside the
    substituted entries; the print does not. The replay follows the print.

  The Eighth Schedule is replayed whole as `S8_1`.

## Replayed by hand in this pass

168 provisions:
- articles 1 … 371D, including articles inserted later;
- 15 Seventh Schedule entries;
- 6 Ninth Schedule entries;
- 5 Tenth Schedule paragraphs;
- Fifth Schedule paragraphs 5 and 6;
- 19 Sixth Schedule paragraphs: 1–6, 8, 9, 12, 12A, 12AA, 12B, 13–17, 20BA and 20BB. They are read from the
  Assam Reorganisation (Meghalaya) Act, 1969 (Fourth Schedule) and the North-Eastern Areas (Reorganisation) Act, 1971
  (Eighth Schedule) in India Code's text, and from the 49th and 101st Amendments. The words of the repealed State of
  Mizoram Act, 1986, s. 39, and of the Sixth Schedule to the Constitution (Amendment) Acts of 1988 and 1995 are the
  print's, as each entry says. Two 1950 commas the transcription lacks are restored from both scans (paragraphs 15 and
  17). Paragraphs 20BA and 20BB apply only to Assam, and only to Tripura and Mizoram, as the print's notes say.
- First Schedule: 35 of the 36 entries in force (`S1_I_1` … `S1_I_28`, `S1_II_1` … `S1_II_9`), keyed by Part and
  today's number.
  - Each entry starts from the 7th Amendment's Schedule of 1-11-1956, or from the Act that inserted it.
  - It then goes through every Act that renamed, renumbered, substituted or extended it: 33 instruments, simulated
    entry by entry with each Act's own "after entry n" and "for the words" checked.
  - The 1956 words agree with the 7th Amendment's Gazette text word for word.
  - Entry 16 (Haryana) is refused (section B).
- Second Schedule: paragraphs 1–4 and 7–12.
  - The 1950 words are from the transcription, and the 1950 salary figures from both scans.
  - The steps are from the 7th Amendment (s. 25 and s. 29 with its Schedule) and the 54th Amendment (s. 4).
- Third Schedule: forms I, II, IIIA, IIIB, V, VI, VIIA, VIIB and VIII.
  - The 1950 words are from the transcription (pages 387–391), with dotted blanks and spacing taken from the scans.
  - The 16th Amendment, s. 5 inserted "uphold the sovereignty and integrity of India" in forms I, IV, V and VIII,
    and inserted forms IIIA, IIIB, VIIA and VIIB.
  - Form IV is refused (section B).
- Article 240, from 1950 through 25 steps.
  - The 7th Amendment substituted it whole, with the heading changing from the 1950 side note.
  - Then the 10th, 12th, 14th, 27th and 37th Amendments, the Laccadive name Act of 1973, the State of Mizoram Act,
    1986, s. 39, the State of Arunachal Pradesh Act, 1986, s. 42, the Goa, Daman and Diu Reorganisation Act, 1987,
    s. 63, the Pondicherry name Act of 2006, and the Dadra and Nagar Haveli and Daman and Diu merger Act of 2019.
  - The Mizoram and Arunachal Pradesh sections were repealed in 2001; their words are Indian Kanoon's copies as
    enacted. The Arunachal Pradesh copy quotes "Pondicherry or Arunachal Pradesh" without the comma before it.
  - Goa's s. 63 is not in our sources. Its change to the provisos ("Goa, Daman and Diu or Pondicherry" to
    "Pondicherry") and to entry (d) is the only difference between the text before it and the print's text after,
    and the entry says so.
  - The print has no note for any of the provisos' changes from 1972 to 1987.
- Sixth Schedule paragraphs 20A, 20B and 20C: each inserted on 16-2-1972 by the Government of Union Territories
  (Amendment) Act, 1971, s. 13, in the print's words, since the Act's words are not in our sources. The print gives
  this substitution two dates: 16-2-1972 at 20A, 20B, 20C and Part III, and 29-4-1972 in note 1 at paragraph 20.
- Fourth Schedule: the table as one provision (`S4_TABLE`).
  - It starts from the 7th Amendment's table of 1-11-1956 (18 entries, Total 220) and goes through 22 Acts to
    today's 31 entries and Total 233.
  - The 14th Amendment's step is moved (section B2).

Each entry's source notes, as it goes, any slip in the copy of the Act we hold that differs from the print. Several
Acts are re-keyed copies, not Gazette scans, so these slips are notes, not findings. Examples:
- the 32nd Amendment's "posts in civil service";
- the 89th Amendment's "of any of such recommendations";
- the 52nd Amendment's "a member of a political party".

## Route fixes found on the way

- **"ibid." after a note naming two Acts.** Art. 371F, note 2 reads "Subs. by s. 56, ibid. … and further subs. by
  s. 43, ibid.". The note before it names the 42nd Amendment (s. 56) and the 44th (s. 43). Each "ibid." now takes the
  Act whose section it names; before, both took the last Act named, the 44th. This changed 371F only. 356 and 352
  read the same way, but their entries are read by hand.
- **Changes never in force.** Notes like "omitted by the 42nd …, s. 18 (date not notified). This amendment was
  omitted by the 44th …" were read as changes made on 20-6-1979. For 100 and 189, that filled the "old" words from the
  transcription's next sub-heading. Such a note is now a change never in force, and the words stay as they are.
  100, 105 and 189 no longer carry 42nd Amendment steps.

## Text extraction fixes found on the way

- `tools/load_constitution.py` dropped a proviso or Explanation set deep after a colon as if it were a heading. This
  affected 124A, 370 and 371A. It is fixed.
- Some lines carrying only a star or omission mark are still dropped (print pp. 87, 129, 194, 263, …). This is not
  yet investigated.
- Foot-of-page notes run into the text, and the replay entries strip them (`refs`). They are in 371D (the Sambamurthy
  note), Fifth Schedule paragraph 6 (the 7th Amendment note), and Ninth Schedule entries 125 and 129 (note figures).
