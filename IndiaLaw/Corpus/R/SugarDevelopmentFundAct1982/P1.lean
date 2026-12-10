import IndiaLaw.Corpus.R.SugarDevelopmentFundAct1982

namespace IndiaLaw.Corpus.R.SugarDevelopmentFundAct1982
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"sugar-development-fund-act-1982", "2", "(a)"⟩, ⟨"sugar-development-fund-act-1982", "6", ""⟩, "section 6"⟩,
  ⟨⟨"sugar-development-fund-act-1982", "2", "(b)"⟩, ⟨"sugar-development-fund-act-1982", "3", ""⟩, "section 3"⟩,
  ⟨⟨"sugar-development-fund-act-1982", "3", "(3)"⟩, ⟨"sugar-development-fund-act-1982", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"sugar-development-fund-act-1982", "5", ""⟩, ⟨"sugar-development-fund-act-1982", "4", ""⟩, "section 4"⟩,
  ⟨⟨"sugar-development-fund-act-1982", "6", "(1)"⟩, ⟨"sugar-development-fund-act-1982", "5", ""⟩, "section 5"⟩,
  ⟨⟨"sugar-development-fund-act-1982", "9", "(2)(a)"⟩, ⟨"sugar-development-fund-act-1982", "4", ""⟩, "section 4"⟩,
  ⟨⟨"sugar-development-fund-act-1982", "9", "(2)(b)"⟩, ⟨"sugar-development-fund-act-1982", "5", ""⟩, "section 5"⟩,
  ⟨⟨"sugar-development-fund-act-1982", "9", "(2)(c)"⟩, ⟨"sugar-development-fund-act-1982", "6", ""⟩, "section 6"⟩,
  ⟨⟨"sugar-development-fund-act-1982", "9", "(2)(d)"⟩, ⟨"sugar-development-fund-act-1982", "8", ""⟩, "section 8"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SugarDevelopmentFundAct1982
