import IndiaLaw.Corpus.R.AfricanDevelopmentFundAct1982

namespace IndiaLaw.Corpus.R.AfricanDevelopmentFundAct1982
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"african-development-fund-act-1982", "7", ""⟩, ⟨"african-development-fund-act-1982", "5", "(2)"⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"african-development-fund-act-1982", "7", ""⟩, ⟨"african-development-fund-act-1982", "6", ""⟩, "section 6"⟩,
  ⟨⟨"african-development-fund-act-1982", "7", ""⟩, ⟨"african-development-fund-act-1982", "5", ""⟩, "section 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AfricanDevelopmentFundAct1982
