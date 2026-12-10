import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BombayReorganisationAct1960
import IndiaLaw.Corpus.A.PublicDebtAct1944
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951
import IndiaLaw.Corpus.A.StatesReorganisationAct1956

namespace IndiaLaw.Corpus.R.BombayReorganisationAct1960
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BombayReorganisationAct1960.index, IndiaLaw.Corpus.A.PublicDebtAct1944.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"bombay-reorganisation-act-1960", "19", "(3)"⟩, ⟨"bombay-reorganisation-act-1960", "19", "(2)(c)"⟩, "clauses (b) and (c) of sub-section (2)"⟩,
  ⟨⟨"bombay-reorganisation-act-1960", "23", "(2)"⟩, ⟨"bombay-reorganisation-act-1960", "23", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"bombay-reorganisation-act-1960", "41", ""⟩, ⟨"states-reorganisation-act-1956", "51", ""⟩, "section 51 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"bombay-reorganisation-act-1960", "60", "(1)(a)"⟩, ⟨"bombay-reorganisation-act-1960", "60", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"bombay-reorganisation-act-1960", "71", ""⟩, ⟨"bombay-reorganisation-act-1960", "47A", ""⟩, "section 47A"⟩,
  ⟨⟨"bombay-reorganisation-act-1960", "71", "(a)"⟩, ⟨"bombay-reorganisation-act-1960", "71", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bombay-reorganisation-act-1960", "73", "(1)"⟩, ⟨"bombay-reorganisation-act-1960", "5A", ""⟩, "sub-section (1) of section 5A"⟩,
  ⟨⟨"bombay-reorganisation-act-1960", "85", ""⟩, ⟨"bombay-reorganisation-act-1960", "85", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"bombay-reorganisation-act-1960", "86", ""⟩, ⟨"states-reorganisation-act-1956", "15", ""⟩, "section 15 of the States Reorganisation Act, 1956"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 4 := by decide +kernel

end IndiaLaw.Corpus.R.BombayReorganisationAct1960
