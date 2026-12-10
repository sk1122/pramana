import IndiaLaw.Corpus.R.BabasahebBhimraoAmbedkarUniversityAct1994

namespace IndiaLaw.Corpus.R.BabasahebBhimraoAmbedkarUniversityAct1994
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "9", "(4)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "9", "(5)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "9", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "26", "(2)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "26", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "29", "(3)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "29", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "31", "(4)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "31", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "32", "(2)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "31", "(2)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "32", "(2)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "31", "(3)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "32", "(2)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "31", "(4)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "32", "(2)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "31", "(5)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(3)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "4", ""⟩, "section 4"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(3)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "27", ""⟩, "section 27"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(1)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(2)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(2)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(6)"⟩, "clause (6)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(4)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(4)(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(4)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(3)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(6)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(5)"⟩, "clause (5)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(4)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(2)"⟩, "clause (2) or clause (3)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(5)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(4)"⟩, "clause (4)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(2)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "28", ""⟩, "section 28"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.BabasahebBhimraoAmbedkarUniversityAct1994
