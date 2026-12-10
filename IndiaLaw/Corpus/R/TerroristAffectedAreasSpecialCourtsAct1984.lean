import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.TerroristAffectedAreasSpecialCourtsAct1984

namespace IndiaLaw.Corpus.R.TerroristAffectedAreasSpecialCourtsAct1984
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.TerroristAffectedAreasSpecialCourtsAct1984.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "15", "(2)(b)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "15", "(2A)"⟩, "sub-section (2A) thereof"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TerroristAffectedAreasSpecialCourtsAct1984
