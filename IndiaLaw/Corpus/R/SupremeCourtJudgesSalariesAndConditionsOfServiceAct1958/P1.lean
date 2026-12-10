import IndiaLaw.Corpus.R.SupremeCourtJudgesSalariesAndConditionsOfServiceAct1958

namespace IndiaLaw.Corpus.R.SupremeCourtJudgesSalariesAndConditionsOfServiceAct1958
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(1)"⟩, ⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(2)(a)"⟩, ⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(2)(i)"⟩, ⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(2)"⟩, ⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(1)(c)"⟩, ⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(1)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(2)(i)"⟩, ⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(4)"⟩, ⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "1", ""⟩, "sections (1), (2) and (3)"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(4)"⟩, ⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "2", ""⟩, "sections (1), (2) and (3)"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(4)"⟩, ⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", ""⟩, "sections (1), (2) and (3)"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(2)(aa)"⟩, ⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(3)"⟩, "sub-section (3) of section 3"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(3)(a)"⟩, ⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "3", "(3)(a)"⟩, "clause (a)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SupremeCourtJudgesSalariesAndConditionsOfServiceAct1958
