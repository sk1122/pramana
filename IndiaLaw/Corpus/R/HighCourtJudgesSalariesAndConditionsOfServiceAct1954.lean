import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.HighCourtJudgesSalariesAndConditionsOfServiceAct1954

namespace IndiaLaw.Corpus.R.HighCourtJudgesSalariesAndConditionsOfServiceAct1954
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.HighCourtJudgesSalariesAndConditionsOfServiceAct1954.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"high-court-judges-salaries-and-conditions-of-service-act-1954", "24", "(3)(a)"⟩, ⟨"high-court-judges-salaries-and-conditions-of-service-act-1954", "24", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"high-court-judges-salaries-and-conditions-of-service-act-1954", "22A", "(2)(b)"⟩, ⟨"high-court-judges-salaries-and-conditions-of-service-act-1954", "22B", ""⟩, "section 22B"⟩,
  ⟨⟨"high-court-judges-salaries-and-conditions-of-service-act-1954", "22A", "(2)(c)"⟩, ⟨"high-court-judges-salaries-and-conditions-of-service-act-1954", "22C", ""⟩, "section 22C"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.HighCourtJudgesSalariesAndConditionsOfServiceAct1954
