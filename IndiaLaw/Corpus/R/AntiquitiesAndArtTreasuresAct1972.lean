import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AntiquitiesAndArtTreasuresAct1972
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.AntiquitiesAndArtTreasuresAct1972
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AntiquitiesAndArtTreasuresAct1972.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"antiquities-and-art-treasures-act-1972", "26", "(2)"⟩, ⟨"antiquities-and-art-treasures-act-1972", "25", "(3)"⟩, "sub-section (2) or sub-section (3) of section 25"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AntiquitiesAndArtTreasuresAct1972
