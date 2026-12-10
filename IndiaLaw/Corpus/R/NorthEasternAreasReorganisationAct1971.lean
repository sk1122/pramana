import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963
import IndiaLaw.Corpus.A.NorthEasternAreasReorganisationAct1971
import IndiaLaw.Corpus.A.PublicDebtAct1944
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.RoadTransportCorporationsAct1950

namespace IndiaLaw.Corpus.R.NorthEasternAreasReorganisationAct1971
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963.index, IndiaLaw.Corpus.A.NorthEasternAreasReorganisationAct1971.index, IndiaLaw.Corpus.A.PublicDebtAct1944.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.RoadTransportCorporationsAct1950.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "31", "(2)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "31", "(1)(i)"⟩, "clause (i)"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "44", "(3)(a)(ii)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "44", "(5)(e)"⟩, "clause (e)"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "98", "(1)(a)"⟩, ⟨"public-debt-act-1944", "2", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "2", "(d)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "28", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 28"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "26", "(1)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "14", ""⟩, "sub-section (2) of section 14"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "26", "(2)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "14", ""⟩, "sub-section (2) of section 14"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "32", "(2)(a)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "15", ""⟩, "sub-section (2) of section 15"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "32", "(2)(b)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "15", ""⟩, "sub-section (2) of section 15"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "33", "(1)(a)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "22", ""⟩, "section 22"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "34", ""⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "22", ""⟩, "sections 22 and 23"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "34", ""⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "23", ""⟩, "sections 22 and 23"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "37", "(1)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "5", "(b)"⟩, "clause (b) of section 5"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "38", "(3)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "28A", ""⟩, "section 28A"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "38", "(4)(a)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "28H", ""⟩, "section 28H"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "56", "(1)"⟩, ⟨"government-of-union-territories-act-1963", "49", ""⟩, "section 49 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "74", "(1)(a)(i)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "74", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "76", "(1)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "64", "(1)"⟩, "sub-section (1) of section 64"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "76", "(1)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "64", "(2)"⟩, "sub-section (2) of section 64"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "88", ""⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "71", "(i)"⟩, "clause (i) of section 71"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "98", "(2)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "14", ""⟩, "sections 14"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "98", "(1)(a)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "98", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "98", "(7)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "52", "(4)"⟩, "sub-section (4) of section 52"⟩,
  ⟨⟨"north-eastern-areas-reorganisation-act-1971", "99", "(2)(iiia)(vi)"⟩, ⟨"north-eastern-areas-reorganisation-act-1971", "17", ""⟩, "section 17"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 12 := by decide +kernel

end IndiaLaw.Corpus.R.NorthEasternAreasReorganisationAct1971
