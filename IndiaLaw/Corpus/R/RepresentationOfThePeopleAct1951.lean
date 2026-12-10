import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963
import IndiaLaw.Corpus.A.NegotiableInstrumentsAct1881
import IndiaLaw.Corpus.A.RegionalRuralBanksAct1976
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951
import IndiaLaw.Corpus.A.StateBankOfIndiaAct1955

namespace IndiaLaw.Corpus.R.RepresentationOfThePeopleAct1951
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963.index, IndiaLaw.Corpus.A.NegotiableInstrumentsAct1881.index, IndiaLaw.Corpus.A.RegionalRuralBanksAct1976.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index, IndiaLaw.Corpus.A.StateBankOfIndiaAct1955.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"representation-of-the-people-act-1951", "60", "(b)(ii)"⟩, ⟨"representation-of-the-people-act-1950", "20", "(3)"⟩, "sub-section (3) of section 20"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "60", "(b)(ii)"⟩, ⟨"representation-of-the-people-act-1950", "20", "(6)"⟩, "sub-section (6) of that section"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"representation-of-the-people-act-1951", "8", "(1)(a)"⟩, ⟨"representation-of-the-people-act-1951", "153A", ""⟩, "section 153A"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "15", "(1)"⟩, ⟨"government-of-union-territories-act-1963", "5", ""⟩, "section 5 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "29C", "(1)(b)"⟩, ⟨"representation-of-the-people-act-1951", "31", "(3)/expl1"⟩, "the Explanation to sub-section (3) of section 31"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "35", ""⟩, ⟨"representation-of-the-people-act-1951", "35", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "36", "(3)"⟩, ⟨"representation-of-the-people-act-1951", "36", "(2)(b)"⟩, "clause (b) or clause (c) of sub-section (2)"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "36", "(3)"⟩, ⟨"representation-of-the-people-act-1951", "36", "(2)(c)"⟩, "clause (b) or clause (c) of sub-section (2)"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "39", "(2)(aa)"⟩, ⟨"representation-of-the-people-act-1951", "36", "(2)(a)"⟩, "clause (a) of sub-section (2) of section 36"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "60", "(a)"⟩, ⟨"representation-of-the-people-act-1950", "20", "(8)(b)"⟩, "clause (a) or clause (b) of sub-section (8) of section 20 of the Representation of the People Act, 1950"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "60", "(b)(i)"⟩, ⟨"representation-of-the-people-act-1951", "20", "(8)(c)"⟩, "clause (c) or clause (d) of sub-section (8) of section 20"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "60", "(b)(i)"⟩, ⟨"representation-of-the-people-act-1951", "20", "(8)(d)"⟩, "clause (c) or clause (d) of sub-section (8) of section 20"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "75A", "(5)(iv)(d)"⟩, ⟨"banking-regulation-act-1949", "5", "(cci)"⟩, "clause (cci) of section 5 of the Banking Regulation Act, 1949"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "77", "(1)(b)(i)"⟩, ⟨"representation-of-the-people-act-1951", "77", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "99", "(1)(a)(i)"⟩, ⟨"representation-of-the-people-act-1951", "99", "(a)(ii)"⟩, "sub-clause (ii) of clause (a)"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "100", "(1)"⟩, ⟨"representation-of-the-people-act-1951", "100", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "150", "(2)"⟩, ⟨"representation-of-the-people-act-1951", "150", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"representation-of-the-people-act-1951", "160", "(1)(a)"⟩, ⟨"representation-of-the-people-act-1951", "30", "(e)"⟩, "clause (e) thereof"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.RepresentationOfThePeopleAct1951
