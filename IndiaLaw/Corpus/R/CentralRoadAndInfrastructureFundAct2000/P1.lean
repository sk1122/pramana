import IndiaLaw.Corpus.R.CentralRoadAndInfrastructureFundAct2000

namespace IndiaLaw.Corpus.R.CentralRoadAndInfrastructureFundAct2000
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "2", "(a)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "6", "(1)"⟩, "sub-section (1) of section 6"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "2", "(c)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "6", "(1)"⟩, "sub-section (1) of section 6"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "3", "(2)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "3", "(3)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "4", ""⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "3", ""⟩, "section 3"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "6", "(2)(a)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "4", ""⟩, "section 4 or section 5"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "6", "(2)(a)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "5", ""⟩, "section 4 or section 5"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "11", "(1)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "10", "(1)(iv)"⟩, "clause (iv) of sub-section (1) of section 10"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "11", "(1)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "7A", ""⟩, "section 7A"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "12", "(2)(a)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "7", ""⟩, "section 7"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "12", "(2)(b)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "8", "(1)"⟩, "sub-section (1) of section 8"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "15", "(2)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "3", ""⟩, "section 3"⟩,
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "15", "(2)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "7", ""⟩, "section 7"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CentralRoadAndInfrastructureFundAct2000
