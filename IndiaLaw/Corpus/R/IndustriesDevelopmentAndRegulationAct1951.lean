import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndustriesDevelopmentAndRegulationAct1951

namespace IndiaLaw.Corpus.R.IndustriesDevelopmentAndRegulationAct1951
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndustriesDevelopmentAndRegulationAct1951.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"industries-development-and-regulation-act-1951", "18FB", "(4)"⟩, ⟨"industries-development-and-regulation-act-1951", "18FB", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"industries-development-and-regulation-act-1951", "18FB", "(5)"⟩, ⟨"industries-development-and-regulation-act-1951", "18FB", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"industries-development-and-regulation-act-1951", "24", "(1)(i)"⟩, ⟨"industries-development-and-regulation-act-1951", "10", "(4)"⟩, "sub-section (1) or sub-section (4) of section 10"⟩,
  ⟨⟨"industries-development-and-regulation-act-1951", "24", "(1)(i)"⟩, ⟨"industries-development-and-regulation-act-1951", "29B", "(2A)"⟩, "sub-sections (2), (2A), (2D), (2F) and (2G) of section 29B"⟩,
  ⟨⟨"industries-development-and-regulation-act-1951", "29B", "(2)"⟩, ⟨"industries-development-and-regulation-act-1951", "13", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 13"⟩,
  ⟨⟨"industries-development-and-regulation-act-1951", "29B", "(2H)"⟩, ⟨"industries-development-and-regulation-act-1951", "29B", "(2A)"⟩, "sub-section (2A)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndustriesDevelopmentAndRegulationAct1951
