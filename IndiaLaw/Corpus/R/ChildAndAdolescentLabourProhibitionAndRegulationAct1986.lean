import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ChildAndAdolescentLabourProhibitionAndRegulationAct1986

namespace IndiaLaw.Corpus.R.ChildAndAdolescentLabourProhibitionAndRegulationAct1986
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ChildAndAdolescentLabourProhibitionAndRegulationAct1986.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"child-and-adolescent-labour-prohibition-and-regulation-act-1986", "18", "(2)(e)"⟩, ⟨"child-and-adolescent-labour-prohibition-and-regulation-act-1986", "14B", ""⟩, "sub-section (4) of section 14B"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.ChildAndAdolescentLabourProhibitionAndRegulationAct1986
