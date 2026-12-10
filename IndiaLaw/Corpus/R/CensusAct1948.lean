import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CensusAct1948

namespace IndiaLaw.Corpus.R.CensusAct1948
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CensusAct1948.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"census-act-1948", "8", "(1)"⟩, ⟨"census-act-1948", "7A", ""⟩, "section 7A"⟩,
  ⟨⟨"census-act-1948", "8", "(1)(ii)"⟩, ⟨"census-act-1948", "7A", ""⟩, "section 7A"⟩,
  ⟨⟨"census-act-1948", "8", "(2)"⟩, ⟨"census-act-1948", "7A", ""⟩, "section 7A"⟩,
  ⟨⟨"census-act-1948", "8", "(2)"⟩, ⟨"census-act-1948", "7B", ""⟩, "section 7B"⟩,
  ⟨⟨"census-act-1948", "8", "(3)"⟩, ⟨"census-act-1948", "7A", ""⟩, "sections 7A to 7F"⟩,
  ⟨⟨"census-act-1948", "8", "(3)"⟩, ⟨"census-act-1948", "7F", ""⟩, "sections 7A to 7F"⟩,
  ⟨⟨"census-act-1948", "8", "(3)"⟩, ⟨"census-act-1948", "7C", ""⟩, "section 7A or section 7C"⟩,
  ⟨⟨"census-act-1948", "11", "(1)(a)"⟩, ⟨"census-act-1948", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"census-act-1948", "18", "(2)"⟩, ⟨"census-act-1948", "7B", ""⟩, "section 7B"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 9 := by decide +kernel

end IndiaLaw.Corpus.R.CensusAct1948
