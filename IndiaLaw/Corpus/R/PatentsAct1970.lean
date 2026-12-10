import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AtomicEnergyAct1962
import IndiaLaw.Corpus.A.PatentsAct1970
import IndiaLaw.Corpus.A.SpecificReliefAct1963
import IndiaLaw.Corpus.A.TradeMarksAct1999

namespace IndiaLaw.Corpus.R.PatentsAct1970
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AtomicEnergyAct1962.index, IndiaLaw.Corpus.A.PatentsAct1970.index, IndiaLaw.Corpus.A.SpecificReliefAct1963.index, IndiaLaw.Corpus.A.TradeMarksAct1999.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"patents-act-1970", "11", "(2)(a)"⟩, ⟨"patents-act-1970", "11", "(3)(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"patents-act-1970", "140", "(1)(i)(a)"⟩, ⟨"patents-act-1970", "140", "(1)(i)(a)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"patents-act-1970", "2", "(1)(la)"⟩, ⟨"patents-act-1970", "25", "(3)"⟩, "sub-section (3) of section 25"⟩,
  ⟨⟨"patents-act-1970", "11A", "(7)"⟩, ⟨"patents-act-1970", "5", ""⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"patents-act-1970", "11B", "(3)"⟩, ⟨"patents-act-1970", "5", ""⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"patents-act-1970", "25", "(1)(b)(i)"⟩, ⟨"patents-act-1970", "25", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"patents-act-1970", "25", "(2)(b)(i)"⟩, ⟨"patents-act-1970", "25", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"patents-act-1970", "69", "(3)(a)"⟩, ⟨"patents-act-1970", "69", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"patents-act-1970", "86", "(1)"⟩, ⟨"patents-act-1970", "84", "(7)(d)"⟩, "clause (d) of sub-section (7) of section 84"⟩,
  ⟨⟨"patents-act-1970", "90", "(1)(vii)"⟩, ⟨"patents-act-1970", "84", "(7)(a)(iii)"⟩, "sub-clause (iii) of clause (a) of sub-section (7) of section 84"⟩,
  ⟨⟨"patents-act-1970", "135", "(2)"⟩, ⟨"patents-act-1970", "136", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 136"⟩,
  ⟨⟨"patents-act-1970", "140", "(1)(i)(a)"⟩, ⟨"patents-act-1970", "140", "(1)(b)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"patents-act-1970", "140", "(1)(i)(a)"⟩, ⟨"patents-act-1970", "140", "(1)(c)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"patents-act-1970", "159", "(2)(ib)"⟩, ⟨"patents-act-1970", "159", "(ii)(A)"⟩, "sub-clause (A) of clause (ii)"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(e)"⟩, ⟨"patents-act-1970", "162", "(6)"⟩, "clause (6)"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(f)"⟩, ⟨"patents-act-1970", "162", "(7)"⟩, "clause 7"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(f)"⟩, ⟨"patents-act-1970", "162", "(ee)"⟩, "sub-clause (ee)"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(g)"⟩, ⟨"patents-act-1970", "162", "(8)"⟩, "clauses (8), (10) and (11)"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(g)"⟩, ⟨"patents-act-1970", "162", "(10)"⟩, "clauses (8), (10) and (11)"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(g)"⟩, ⟨"patents-act-1970", "162", "(11)"⟩, "clauses (8), (10) and (11)"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(h)"⟩, ⟨"patents-act-1970", "51B", ""⟩, "section 51B"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(h)"⟩, ⟨"patents-act-1970", "59A", ""⟩, "section 59A"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(b)"⟩, ⟨"patents-act-1970", "71A", ""⟩, "Section 71A"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(b)"⟩, ⟨"patents-act-1970", "74A", ""⟩, "sections 74A and 75"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(a)(iii)"⟩, ⟨"patents-act-1970", "162", "(eee)"⟩, "clause (eee)"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(b)"⟩, ⟨"patents-act-1970", "162", "(2A)"⟩, "sub-section (2A)"⟩,
  ⟨⟨"patents-act-1970", "162", "(5)(b)"⟩, ⟨"patents-act-1970", "78A", ""⟩, "section 78A"⟩,
  ⟨⟨"patents-act-1970", "162", "(4)"⟩, ⟨"patents-act-1970", "78B", ""⟩, "sections 78B, 78C, 78D and 78E"⟩,
  ⟨⟨"patents-act-1970", "162", "(4)"⟩, ⟨"patents-act-1970", "78C", ""⟩, "sections 78B, 78C, 78D and 78E"⟩,
  ⟨⟨"patents-act-1970", "162", "(4)"⟩, ⟨"patents-act-1970", "78D", ""⟩, "sections 78B, 78C, 78D and 78E"⟩,
  ⟨⟨"patents-act-1970", "162", "(4)"⟩, ⟨"patents-act-1970", "78E", ""⟩, "sections 78B, 78C, 78D and 78E"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 11 := by decide +kernel

end IndiaLaw.Corpus.R.PatentsAct1970
