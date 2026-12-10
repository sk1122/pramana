import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.GoaDamanAndDiuReorganisationAct1987
import IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951

namespace IndiaLaw.Corpus.R.GoaDamanAndDiuReorganisationAct1987
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.GoaDamanAndDiuReorganisationAct1987.index, IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"goa-daman-and-diu-reorganisation-act-1987", "60", "(2)"⟩, ⟨"goa-daman-and-diu-reorganisation-act-1987", "59", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"goa-daman-and-diu-reorganisation-act-1987", "13", "(2)"⟩, ⟨"government-of-union-territories-act-1963", "5", ""⟩, "section 5 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"goa-daman-and-diu-reorganisation-act-1987", "32", "(1)"⟩, ⟨"government-of-union-territories-act-1963", "49", ""⟩, "section 49 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"goa-daman-and-diu-reorganisation-act-1987", "45", "(1)(a)"⟩, ⟨"goa-daman-and-diu-reorganisation-act-1987", "45", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"goa-daman-and-diu-reorganisation-act-1987", "47", "(a)"⟩, ⟨"goa-daman-and-diu-reorganisation-act-1987", "47", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"goa-daman-and-diu-reorganisation-act-1987", "60", "(1)(a)"⟩, ⟨"goa-daman-and-diu-reorganisation-act-1987", "60", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.GoaDamanAndDiuReorganisationAct1987
