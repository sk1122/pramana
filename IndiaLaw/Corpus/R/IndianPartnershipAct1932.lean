import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianPartnershipAct1932
import IndiaLaw.Corpus.A.PresidencySmallCauseCourtsAct1882

namespace IndiaLaw.Corpus.R.IndianPartnershipAct1932
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianPartnershipAct1932.index, IndiaLaw.Corpus.A.PresidencySmallCauseCourtsAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"indian-partnership-act-1932", "74", "(10)"⟩, ⟨"indian-partnership-act-1932", "64", "(1)"⟩, "sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-partnership-act-1932", "3", ""⟩, ⟨"indian-partnership-act-1932", "3", "(2)"⟩, "sub-section (2) of Section 3"⟩,
  ⟨⟨"indian-partnership-act-1932", "30", "(9)"⟩, ⟨"indian-partnership-act-1932", "30", "(8)"⟩, "sub-sections (7) and (8)"⟩,
  ⟨⟨"indian-partnership-act-1932", "59", "(4)"⟩, ⟨"indian-partnership-act-1932", "59A", ""⟩, "section 59A of the Indian Partnership Act, 1932"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.IndianPartnershipAct1932
