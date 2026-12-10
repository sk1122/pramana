import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.LegislativeAssemblyOfNagalandChangeInRepresentationAct1968
import IndiaLaw.Corpus.A.StateOfNagalandAct1962

namespace IndiaLaw.Corpus.R.LegislativeAssemblyOfNagalandChangeInRepresentationAct1968
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.LegislativeAssemblyOfNagalandChangeInRepresentationAct1968.index, IndiaLaw.Corpus.A.StateOfNagalandAct1962.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"legislative-assembly-of-nagaland-change-in-representation-act-1968", "5", ""⟩, ⟨"state-of-nagaland-act-1962", "11", ""⟩, "section 11"⟩,
  ⟨⟨"legislative-assembly-of-nagaland-change-in-representation-act-1968", "5", ""⟩, ⟨"legislative-assembly-of-nagaland-change-in-representation-act-1968", "5", "(2)"⟩, "clause (2)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.LegislativeAssemblyOfNagalandChangeInRepresentationAct1968
