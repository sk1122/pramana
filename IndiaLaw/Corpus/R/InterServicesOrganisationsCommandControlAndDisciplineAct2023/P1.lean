import IndiaLaw.Corpus.R.InterServicesOrganisationsCommandControlAndDisciplineAct2023

namespace IndiaLaw.Corpus.R.InterServicesOrganisationsCommandControlAndDisciplineAct2023
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"inter-services-organisations-command-control-and-discipline-act-2023", "2", ""⟩, ⟨"inter-services-organisations-command-control-and-discipline-act-2023", "4", ""⟩, "section 4"⟩,
  ⟨⟨"inter-services-organisations-command-control-and-discipline-act-2023", "3", "(1)(i)"⟩, ⟨"navy-act-1957", "3", "(16)"⟩, "clause (16) of section 3 of the Navy Act, 1957"⟩,
  ⟨⟨"inter-services-organisations-command-control-and-discipline-act-2023", "4", "(1)"⟩, ⟨"inter-services-organisations-command-control-and-discipline-act-2023", "3", "(1)(i)"⟩, "clause (i) of sub-section (1) of section 3"⟩,
  ⟨⟨"inter-services-organisations-command-control-and-discipline-act-2023", "4", "(2)"⟩, ⟨"inter-services-organisations-command-control-and-discipline-act-2023", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"inter-services-organisations-command-control-and-discipline-act-2023", "4", "(3)"⟩, ⟨"inter-services-organisations-command-control-and-discipline-act-2023", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"inter-services-organisations-command-control-and-discipline-act-2023", "7", "(2)"⟩, ⟨"inter-services-organisations-command-control-and-discipline-act-2023", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"inter-services-organisations-command-control-and-discipline-act-2023", "7", "(2)(d)"⟩, ⟨"inter-services-organisations-command-control-and-discipline-act-2023", "4", ""⟩, "section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.InterServicesOrganisationsCommandControlAndDisciplineAct2023
