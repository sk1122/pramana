import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianChristianMarriageAct1872

namespace IndiaLaw.Corpus.R.IndianChristianMarriageAct1872
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianChristianMarriageAct1872.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-christian-marriage-act-1872", "37", ""⟩, ⟨"indian-christian-marriage-act-1872", "5", ""⟩, "clause (1), clause (2) or clause (3) of section 5"⟩,
  ⟨⟨"indian-christian-marriage-act-1872", "68", ""⟩, ⟨"indian-christian-marriage-act-1872", "5", ""⟩, "section 5"⟩,
  ⟨⟨"indian-christian-marriage-act-1872", "77", ""⟩, ⟨"indian-christian-marriage-act-1872", "4", ""⟩, "sections 4 and 5"⟩,
  ⟨⟨"indian-christian-marriage-act-1872", "77", ""⟩, ⟨"indian-christian-marriage-act-1872", "5", ""⟩, "sections 4 and 5"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 4 := by decide +kernel

end IndiaLaw.Corpus.R.IndianChristianMarriageAct1872
