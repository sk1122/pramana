import IndiaLaw.Corpus.R.NalandaUniversityAct2010

namespace IndiaLaw.Corpus.R.NalandaUniversityAct2010
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"nalanda-university-act-2010", "3", "(g)"⟩, ⟨"nalanda-university-act-2010", "17", ""⟩, "section 17"⟩,
  ⟨⟨"nalanda-university-act-2010", "3", "(h)"⟩, ⟨"nalanda-university-act-2010", "7", ""⟩, "section 7"⟩,
  ⟨⟨"nalanda-university-act-2010", "3", "(o)"⟩, ⟨"nalanda-university-act-2010", "16", ""⟩, "section 16"⟩,
  ⟨⟨"nalanda-university-act-2010", "3", "(t)"⟩, ⟨"nalanda-university-act-2010", "4", ""⟩, "section 4"⟩,
  ⟨⟨"nalanda-university-act-2010", "5", "(d)"⟩, ⟨"nalanda-university-act-2010", "33", ""⟩, "section 33"⟩,
  ⟨⟨"nalanda-university-act-2010", "5", "(f)"⟩, ⟨"nalanda-university-act-2010", "14", ""⟩, "section 14"⟩,
  ⟨⟨"nalanda-university-act-2010", "7", "(2)"⟩, ⟨"nalanda-university-act-2010", "7", "(1)(c)"⟩, "clauses (c) to (g) of sub-section (1)"⟩,
  ⟨⟨"nalanda-university-act-2010", "7", "(2)"⟩, ⟨"nalanda-university-act-2010", "7", "(1)(d)"⟩, "clauses (c) to (g) of sub-section (1)"⟩,
  ⟨⟨"nalanda-university-act-2010", "7", "(2)"⟩, ⟨"nalanda-university-act-2010", "7", "(1)(e)"⟩, "clauses (c) to (g) of sub-section (1)"⟩,
  ⟨⟨"nalanda-university-act-2010", "7", "(2)"⟩, ⟨"nalanda-university-act-2010", "7", "(1)(f)"⟩, "clauses (c) to (g) of sub-section (1)"⟩,
  ⟨⟨"nalanda-university-act-2010", "7", "(2)"⟩, ⟨"nalanda-university-act-2010", "7", "(1)(g)"⟩, "clauses (c) to (g) of sub-section (1)"⟩,
  ⟨⟨"nalanda-university-act-2010", "7", "(4)"⟩, ⟨"nalanda-university-act-2010", "7", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"nalanda-university-act-2010", "8", "(2)"⟩, ⟨"nalanda-university-act-2010", "7", "(1)(c)"⟩, "clauses (c) to (g) of sub-section (1) of section 7"⟩,
  ⟨⟨"nalanda-university-act-2010", "8", "(2)"⟩, ⟨"nalanda-university-act-2010", "7", "(1)(d)"⟩, "clauses (c) to (g) of sub-section (1) of section 7"⟩,
  ⟨⟨"nalanda-university-act-2010", "8", "(2)"⟩, ⟨"nalanda-university-act-2010", "7", "(1)(e)"⟩, "clauses (c) to (g) of sub-section (1) of section 7"⟩,
  ⟨⟨"nalanda-university-act-2010", "8", "(2)"⟩, ⟨"nalanda-university-act-2010", "7", "(1)(f)"⟩, "clauses (c) to (g) of sub-section (1) of section 7"⟩,
  ⟨⟨"nalanda-university-act-2010", "8", "(2)"⟩, ⟨"nalanda-university-act-2010", "7", "(1)(g)"⟩, "clauses (c) to (g) of sub-section (1) of section 7"⟩,
  ⟨⟨"nalanda-university-act-2010", "24", "(2)"⟩, ⟨"nalanda-university-act-2010", "24", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"nalanda-university-act-2010", "28", "(2)"⟩, ⟨"nalanda-university-act-2010", "28", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"nalanda-university-act-2010", "33", "(4)"⟩, ⟨"nalanda-university-act-2010", "33", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"nalanda-university-act-2010", "34", "(2)"⟩, ⟨"nalanda-university-act-2010", "33", "(2)"⟩, "sub-sections (2), (3), (4) and (5) of section 33"⟩,
  ⟨⟨"nalanda-university-act-2010", "34", "(2)"⟩, ⟨"nalanda-university-act-2010", "33", "(3)"⟩, "sub-sections (2), (3), (4) and (5) of section 33"⟩,
  ⟨⟨"nalanda-university-act-2010", "34", "(2)"⟩, ⟨"nalanda-university-act-2010", "33", "(4)"⟩, "sub-sections (2), (3), (4) and (5) of section 33"⟩,
  ⟨⟨"nalanda-university-act-2010", "34", "(2)"⟩, ⟨"nalanda-university-act-2010", "33", "(5)"⟩, "sub-sections (2), (3), (4) and (5) of section 33"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NalandaUniversityAct2010
