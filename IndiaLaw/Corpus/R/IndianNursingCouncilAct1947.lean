import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianNursingCouncilAct1947

namespace IndiaLaw.Corpus.R.IndianNursingCouncilAct1947
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianNursingCouncilAct1947.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-nursing-council-act-1947", "10", "(4)"⟩, ⟨"indian-nursing-council-act-1947", "10", "(2)"⟩, "sub-sections (2) and (3)"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "10", "(4)"⟩, ⟨"indian-nursing-council-act-1947", "10", "(3)"⟩, "sub-sections (2) and (3)"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "14", "(1)(a)"⟩, ⟨"indian-nursing-council-act-1947", "14", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "14", "(3)"⟩, ⟨"indian-nursing-council-act-1947", "14", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "14", "(3)(a)"⟩, ⟨"indian-nursing-council-act-1947", "14", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndianNursingCouncilAct1947
