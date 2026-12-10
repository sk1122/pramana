import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DadraAndNagarHaveliAndDamanAndDiuMergerOfUnionTerritoriesAct2019
import IndiaLaw.Corpus.A.GoaDamanAndDiuReorganisationAct1987

namespace IndiaLaw.Corpus.R.DadraAndNagarHaveliAndDamanAndDiuMergerOfUnionTerritoriesAct2019
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DadraAndNagarHaveliAndDamanAndDiuMergerOfUnionTerritoriesAct2019.index, IndiaLaw.Corpus.A.GoaDamanAndDiuReorganisationAct1987.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"dadra-and-nagar-haveli-and-daman-and-diu-merger-of-union-territories-act-2019", "4", ""⟩, ⟨"dadra-and-nagar-haveli-and-daman-and-diu-merger-of-union-territories-act-2019", "4", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"dadra-and-nagar-haveli-and-daman-and-diu-merger-of-union-territories-act-2019", "16", "(1)(a)"⟩, ⟨"dadra-and-nagar-haveli-and-daman-and-diu-merger-of-union-territories-act-2019", "16", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"dadra-and-nagar-haveli-and-daman-and-diu-merger-of-union-territories-act-2019", "16", "(2)"⟩, ⟨"dadra-and-nagar-haveli-and-daman-and-diu-merger-of-union-territories-act-2019", "16", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.DadraAndNagarHaveliAndDamanAndDiuMergerOfUnionTerritoriesAct2019
