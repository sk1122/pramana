import IndiaLaw.Corpus.R.RevenueRecoveryAct1890

namespace IndiaLaw.Corpus.R.RevenueRecoveryAct1890
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"revenue-recovery-act-1890", "2", "(2)"⟩, ⟨"revenue-recovery-act-1890", "2", "(2)"⟩, "clause (2) of section 2 of the Revenue Recovery Act, 1890"⟩,
  ⟨⟨"revenue-recovery-act-1890", "3", "(1)(a)"⟩, ⟨"revenue-recovery-act-1890", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "3", "(3)"⟩, ⟨"revenue-recovery-act-1890", "3", ""⟩, "Section 3"⟩,
  ⟨⟨"revenue-recovery-act-1890", "3", "(3)"⟩, ⟨"revenue-recovery-act-1890", "3", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "3", "(3)"⟩, ⟨"revenue-recovery-act-1890", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"revenue-recovery-act-1890", "4", "(2)"⟩, ⟨"revenue-recovery-act-1890", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "4", "(3)"⟩, ⟨"revenue-recovery-act-1890", "4", ""⟩, "section 4"⟩,
  ⟨⟨"revenue-recovery-act-1890", "4", "(3)(b)"⟩, ⟨"revenue-recovery-act-1890", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "4", "(3)(b)"⟩, ⟨"revenue-recovery-act-1890", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "5", ""⟩, ⟨"revenue-recovery-act-1890", "5", ""⟩, "section 5"⟩,
  ⟨⟨"revenue-recovery-act-1890", "5", ""⟩, ⟨"revenue-recovery-act-1890", "5", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "5", ""⟩, ⟨"revenue-recovery-act-1890", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "5", "(3)"⟩, ⟨"revenue-recovery-act-1890", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "5", "(4)"⟩, ⟨"revenue-recovery-act-1890", "4", ""⟩, "section 4"⟩,
  ⟨⟨"revenue-recovery-act-1890", "5", "(4)"⟩, ⟨"revenue-recovery-act-1890", "1", ""⟩, "section (1) of section 3"⟩,
  ⟨⟨"revenue-recovery-act-1890", "5", "(4)"⟩, ⟨"revenue-recovery-act-1890", "5", ""⟩, "section 5"⟩,
  ⟨⟨"revenue-recovery-act-1890", "5", "(4)"⟩, ⟨"revenue-recovery-act-1890", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"revenue-recovery-act-1890", "6", "(5)"⟩, ⟨"revenue-recovery-act-1890", "6", ""⟩, "section 6"⟩,
  ⟨⟨"revenue-recovery-act-1890", "6", "(5)"⟩, ⟨"revenue-recovery-act-1890", "6", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "6", "(5)(b)"⟩, ⟨"revenue-recovery-act-1890", "6", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "6", "(5)(c)"⟩, ⟨"revenue-recovery-act-1890", "6", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "9", "(1)"⟩, ⟨"revenue-recovery-act-1890", "4", ""⟩, "section 4"⟩,
  ⟨⟨"revenue-recovery-act-1890", "9", "(3)"⟩, ⟨"revenue-recovery-act-1890", "1", ""⟩, "sections (1) and (2)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "9", "(3)"⟩, ⟨"revenue-recovery-act-1890", "2", ""⟩, "sections (1) and (2)"⟩,
  ⟨⟨"revenue-recovery-act-1890", "10", ""⟩, ⟨"revenue-recovery-act-1890", "10", ""⟩, "section 10"⟩,
  ⟨⟨"revenue-recovery-act-1890", "10", "(1)"⟩, ⟨"revenue-recovery-act-1890", "3", ""⟩, "section 3"⟩,
  ⟨⟨"revenue-recovery-act-1890", "10", "(1)"⟩, ⟨"revenue-recovery-act-1890", "10", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.RevenueRecoveryAct1890
