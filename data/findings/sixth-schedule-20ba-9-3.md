# Sixth Schedule, paragraph 20BA cites a sub-paragraph that does not exist in Assam

Source: The Constitution of India, Legislative Department, English edition as on 10 September 2026
(`sources/constitution/coi-2026-en.pdf`, sha256 `c2e0f5f7a670d362038190d6792a688a37c25b3918b62f924cb7fe7444ae2608`),
Sixth Schedule.

| Fact | Where in the official text |
|---|---|
| Paragraph 20BA applies only in Assam | footnote: "Paragraph 20BA has been inserted in its application to the State of Assam by the Sixth Schedule, to the Constitution (Amendment) Act, 1995 (42 of 1995), s. 2 (w.e.f. 12-9-1995)" |
| 20BA lists the Governor's functions he discharges in his discretion, including those "under ... sub-paragraph (3) of paragraph 9" | body of paragraph 20BA |
| Paragraph 9 as it applies everywhere has sub-paragraphs (1) and (2) only | body of paragraph 9 |
| Sub-paragraph 9(3) exists only in Tripura and Mizoram | footnote: "Paragraph 9 has been amended in its application to the States of Tripura and Mizoram by the Sixth Schedule to the Constitution (Amendment) Act, 1988 (67 of 1988), s. 2 ... so as to insert the following sub-paragraph after sub-paragraph (2)" |
| No footnote inserts a 9(3) for Assam | all "in its application to" footnotes of the Sixth Schedule (`data/constitution/sixth-schedule-applications.tsv`) |
| Paragraph 20BB (Tripura and Mizoram, 1988) has the same list, including "sub-paragraph (3) of paragraph 9", which does exist there | body and footnote of paragraph 20BB |

So in the only State where 20BA applies, "sub-paragraph (3) of paragraph 9" names nothing. The list in 20BA follows
the list in 20BB almost word for word, which suggests it was carried over from the 1988 text.

Proved in `IndiaLaw.Constitution.SixthScheduleStates`:
- `dangling_resolve_nowhere`: the reference 20BA → 9(3) does not resolve in the text that applies everywhere, and
  none of the States 20BA applies in (Assam) has 9(3);
- `in_application_resolve`: 20BB → 9(3) resolves in every State 20BB applies in.

Not checked: the Gazette text of Act 42 of 1995 itself (not on India Code; not found online). If that Act inserted a
9(3) for Assam that the consolidated text left out, the fault is in the consolidated text instead.
