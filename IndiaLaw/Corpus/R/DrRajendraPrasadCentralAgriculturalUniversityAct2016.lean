import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DrRajendraPrasadCentralAgriculturalUniversityAct2016

namespace IndiaLaw.Corpus.R.DrRajendraPrasadCentralAgriculturalUniversityAct2016
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DrRajendraPrasadCentralAgriculturalUniversityAct2016.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"dr-rajendra-prasad-central-agricultural-university-act-2016", "25", ""⟩, ⟨"dr-rajendra-prasad-central-agricultural-university-act-2016", "17", "(7)"⟩, "clause (7) of section 17"⟩,
  ⟨⟨"dr-rajendra-prasad-central-agricultural-university-act-2016", "46", "(7)"⟩, ⟨"dr-rajendra-prasad-central-agricultural-university-act-2016", "46", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"dr-rajendra-prasad-central-agricultural-university-act-2016", "46", "(7)(i)"⟩, ⟨"dr-rajendra-prasad-central-agricultural-university-act-2016", "46", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"dr-rajendra-prasad-central-agricultural-university-act-2016", "46", "(2)"⟩, ⟨"dr-rajendra-prasad-central-agricultural-university-act-2016", "27", "(1)(n)"⟩, "clause (n) of sub-section (1) thereof"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.DrRajendraPrasadCentralAgriculturalUniversityAct2016
