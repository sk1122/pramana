import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.EpidemicDiseasesAct1897

namespace IndiaLaw.Corpus.R.EpidemicDiseasesAct1897
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.EpidemicDiseasesAct1897.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"epidemic-diseases-act-1897", "6", "(3)(i)"⟩, ⟨"epidemic-diseases-act-1897", "3", ""⟩, "sub-section (2) or sub-section (3) of section 3"⟩,
  ⟨⟨"epidemic-diseases-act-1897", "6", "(3)(ii)"⟩, ⟨"epidemic-diseases-act-1897", "3", ""⟩, "sub-section (2) or sub-section (3) of section 3"⟩,
  ⟨⟨"epidemic-diseases-act-1897", "6", "(3)(iii)"⟩, ⟨"epidemic-diseases-act-1897", "3", ""⟩, "sub-section (2) or sub-section (3) of section 3"⟩,
  ⟨⟨"epidemic-diseases-act-1897", "6", "(3)(iv)"⟩, ⟨"epidemic-diseases-act-1897", "2", ""⟩, "section (2)"⟩,
  ⟨⟨"epidemic-diseases-act-1897", "6", "(3)(iv)"⟩, ⟨"epidemic-diseases-act-1897", "3", ""⟩, "sub-section (3) of section 3"⟩,
  ⟨⟨"epidemic-diseases-act-1897", "6", "(1)"⟩, ⟨"epidemic-diseases-act-1897", "3", ""⟩, "sub-section (3) of section 3"⟩,
  ⟨⟨"epidemic-diseases-act-1897", "6", "(2)"⟩, ⟨"epidemic-diseases-act-1897", "3B", ""⟩, "section 3B"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 7 := by decide +kernel

end IndiaLaw.Corpus.R.EpidemicDiseasesAct1897
