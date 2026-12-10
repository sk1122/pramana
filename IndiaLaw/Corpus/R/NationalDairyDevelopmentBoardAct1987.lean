import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.EssentialCommoditiesAct1955
import IndiaLaw.Corpus.A.NationalDairyDevelopmentBoardAct1987
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.NationalDairyDevelopmentBoardAct1987
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.EssentialCommoditiesAct1955.index, IndiaLaw.Corpus.A.NationalDairyDevelopmentBoardAct1987.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-dairy-development-board-act-1987", "3", "(f)"⟩, ⟨"essential-commodities-act-1955", "2", ""⟩, "clause (a) of section 2 of the Essential Commodities Act, 1955"⟩,
  ⟨⟨"national-dairy-development-board-act-1987", "15", "(a)"⟩, ⟨"national-dairy-development-board-act-1987", "15", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.NationalDairyDevelopmentBoardAct1987
