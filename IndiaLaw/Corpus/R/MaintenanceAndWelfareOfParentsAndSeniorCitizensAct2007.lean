import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.MaintenanceAndWelfareOfParentsAndSeniorCitizensAct2007

namespace IndiaLaw.Corpus.R.MaintenanceAndWelfareOfParentsAndSeniorCitizensAct2007
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.MaintenanceAndWelfareOfParentsAndSeniorCitizensAct2007.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"maintenance-and-welfare-of-parents-and-senior-citizens-act-2007", "7", "(6)"⟩, ⟨"maintenance-and-welfare-of-parents-and-senior-citizens-act-2007", "5", "(1)/expl1"⟩, "Explanation to sub-section (1) of section 5"⟩,
  ⟨⟨"maintenance-and-welfare-of-parents-and-senior-citizens-act-2007", "23", "(3)"⟩, ⟨"maintenance-and-welfare-of-parents-and-senior-citizens-act-2007", "5", "(1)/expl1"⟩, "Explanation to sub-section (1) of section 5"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MaintenanceAndWelfareOfParentsAndSeniorCitizensAct2007
