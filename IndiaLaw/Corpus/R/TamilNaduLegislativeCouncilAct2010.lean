import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951
import IndiaLaw.Corpus.A.TamilNaduLegislativeCouncilAct2010

namespace IndiaLaw.Corpus.R.TamilNaduLegislativeCouncilAct2010
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index, IndiaLaw.Corpus.A.TamilNaduLegislativeCouncilAct2010.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"tamil-nadu-legislative-council-act-2010", "3", "(2)(b)"⟩, ⟨"tamil-nadu-legislative-council-act-2010", "3", "(d)"⟩, "sub-clause (d)"⟩,
  ⟨⟨"tamil-nadu-legislative-council-act-2010", "3", "(2)(b)"⟩, ⟨"tamil-nadu-legislative-council-act-2010", "3", "(e)"⟩, "sub-clause (e)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TamilNaduLegislativeCouncilAct2010
