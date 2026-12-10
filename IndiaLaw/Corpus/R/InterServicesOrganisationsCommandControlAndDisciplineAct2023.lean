import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AirForceAct1950
import IndiaLaw.Corpus.A.ArmyAct1950
import IndiaLaw.Corpus.A.InterServicesOrganisationsCommandControlAndDisciplineAct2023
import IndiaLaw.Corpus.A.NavyAct1957

namespace IndiaLaw.Corpus.R.InterServicesOrganisationsCommandControlAndDisciplineAct2023
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AirForceAct1950.index, IndiaLaw.Corpus.A.ArmyAct1950.index, IndiaLaw.Corpus.A.InterServicesOrganisationsCommandControlAndDisciplineAct2023.index, IndiaLaw.Corpus.A.NavyAct1957.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"inter-services-organisations-command-control-and-discipline-act-2023", "3", "(1)(i)"⟩, ⟨"air-force-act-1950", "4", "(xxiii)"⟩, "clause (xxiii) of section 4 of the Air Force Act, 1950"⟩,
  ⟨⟨"inter-services-organisations-command-control-and-discipline-act-2023", "3", "(1)(i)"⟩, ⟨"army-act-1950", "3", "(xviii)"⟩, "clause (xviii) of section 3 of the Army Act, 1950"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.InterServicesOrganisationsCommandControlAndDisciplineAct2023
