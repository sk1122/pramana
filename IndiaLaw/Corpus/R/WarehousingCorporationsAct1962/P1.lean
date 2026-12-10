import IndiaLaw.Corpus.R.WarehousingCorporationsAct1962

namespace IndiaLaw.Corpus.R.WarehousingCorporationsAct1962
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"warehousing-corporations-act-1962", "9", "(a)"⟩, ⟨"warehousing-corporations-act-1962", "8", ""⟩, "section 8"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "12", "(4)"⟩, ⟨"warehousing-corporations-act-1962", "12", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "17", "(2)(b)"⟩, ⟨"warehousing-corporations-act-1962", "16", "(2)(c)"⟩, "clause (c) or clause (d) of sub-section (2) of section 16"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "17", "(2)(b)"⟩, ⟨"warehousing-corporations-act-1962", "16", "(2)(d)"⟩, "clause (c) or clause (d) of sub-section (2) of section 16"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "17", "(2)"⟩, ⟨"warehousing-corporations-act-1962", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "17", "(4)"⟩, ⟨"warehousing-corporations-act-1962", "17", "(1)"⟩, "sub-sections (1), (2) and (3)"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "17", "(4)"⟩, ⟨"warehousing-corporations-act-1962", "17", "(2)"⟩, "sub-sections (1), (2) and (3)"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "17", "(4)"⟩, ⟨"warehousing-corporations-act-1962", "17", "(3)"⟩, "sub-sections (1), (2) and (3)"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "17", "(1)(b)"⟩, ⟨"warehousing-corporations-act-1962", "17", "(a)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "17", "(1)(b)"⟩, ⟨"warehousing-corporations-act-1962", "17", "(1)(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "22", "(a)"⟩, ⟨"warehousing-corporations-act-1962", "21", ""⟩, "section 21"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(2)"⟩, ⟨"warehousing-corporations-act-1962", "25", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"warehousing-corporations-act-1962", "25", "(3)"⟩, ⟨"warehousing-corporations-act-1962", "25", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.WarehousingCorporationsAct1962
