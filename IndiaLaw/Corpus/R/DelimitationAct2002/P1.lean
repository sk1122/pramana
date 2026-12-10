import IndiaLaw.Corpus.R.DelimitationAct2002

namespace IndiaLaw.Corpus.R.DelimitationAct2002
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"delimitation-act-2002", "2", "(b)"⟩, ⟨"delimitation-act-2002", "5", ""⟩, "section 5"⟩,
  ⟨⟨"delimitation-act-2002", "2", "(c)"⟩, ⟨"delimitation-act-2002", "3", ""⟩, "section 3"⟩,
  ⟨⟨"delimitation-act-2002", "3", "(b)"⟩, ⟨"delimitation-act-2002", "6", ""⟩, "section 6"⟩,
  ⟨⟨"delimitation-act-2002", "4", "(2)"⟩, ⟨"delimitation-act-2002", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delimitation-act-2002", "5", "(3)"⟩, ⟨"delimitation-act-2002", "5", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"delimitation-act-2002", "5", "(5)(a)"⟩, ⟨"delimitation-act-2002", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delimitation-act-2002", "6", ""⟩, ⟨"delimitation-act-2002", "3", ""⟩, "section 3"⟩,
  ⟨⟨"delimitation-act-2002", "6", ""⟩, ⟨"delimitation-act-2002", "5", ""⟩, "section 5"⟩,
  ⟨⟨"delimitation-act-2002", "7", "(3)"⟩, ⟨"delimitation-act-2002", "7", "(1)(a)"⟩, "clauses (a) to (c) of sub-section (1)"⟩,
  ⟨⟨"delimitation-act-2002", "7", "(3)"⟩, ⟨"delimitation-act-2002", "7", "(1)(b)"⟩, "clauses (a) to (c) of sub-section (1)"⟩,
  ⟨⟨"delimitation-act-2002", "7", "(3)"⟩, ⟨"delimitation-act-2002", "7", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"delimitation-act-2002", "8", "(a)"⟩, ⟨"delimitation-act-2002", "4", ""⟩, "section 4"⟩,
  ⟨⟨"delimitation-act-2002", "8", "(a)"⟩, ⟨"delimitation-act-2002", "8", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"delimitation-act-2002", "9", "(1)"⟩, ⟨"delimitation-act-2002", "8", ""⟩, "section 8"⟩,
  ⟨⟨"delimitation-act-2002", "10", "(1)"⟩, ⟨"delimitation-act-2002", "8", ""⟩, "section 8 or section 9"⟩,
  ⟨⟨"delimitation-act-2002", "10", "(1)"⟩, ⟨"delimitation-act-2002", "9", ""⟩, "section 8 or section 9"⟩,
  ⟨⟨"delimitation-act-2002", "10", "(4)"⟩, ⟨"delimitation-act-2002", "10", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"delimitation-act-2002", "10", "(5)"⟩, ⟨"delimitation-act-2002", "10", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"delimitation-act-2002", "10", "(6)"⟩, ⟨"delimitation-act-2002", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delimitation-act-2002", "10", "(6)"⟩, ⟨"delimitation-act-2002", "3", ""⟩, "section 3"⟩,
  ⟨⟨"delimitation-act-2002", "10A", "(1)"⟩, ⟨"delimitation-act-2002", "4", ""⟩, "sections 4, 8 and 9"⟩,
  ⟨⟨"delimitation-act-2002", "10A", "(1)"⟩, ⟨"delimitation-act-2002", "8", ""⟩, "sections 4, 8 and 9"⟩,
  ⟨⟨"delimitation-act-2002", "10A", "(1)"⟩, ⟨"delimitation-act-2002", "9", ""⟩, "sections 4, 8 and 9"⟩,
  ⟨⟨"delimitation-act-2002", "10B", ""⟩, ⟨"delimitation-act-2002", "10", "(2)"⟩, "sub-section (2) of section 10"⟩,
  ⟨⟨"delimitation-act-2002", "11", "(1)(a)"⟩, ⟨"delimitation-act-2002", "9", ""⟩, "section 9"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DelimitationAct2002
