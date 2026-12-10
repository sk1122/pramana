import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArmyAct1950
import IndiaLaw.Corpus.A.AssamRiflesAct2006

namespace IndiaLaw.Corpus.R.AssamRiflesAct2006
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArmyAct1950.index, IndiaLaw.Corpus.A.AssamRiflesAct2006.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"assam-rifles-act-2006", "63", "(2)"⟩, ⟨"assam-rifles-act-2006", "62", "(a)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"assam-rifles-act-2006", "63", "(2)"⟩, ⟨"assam-rifles-act-2006", "62", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"assam-rifles-act-2006", "63", "(2)"⟩, ⟨"assam-rifles-act-2006", "62", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"assam-rifles-act-2006", "63", "(3)"⟩, ⟨"assam-rifles-act-2006", "62", "(a)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"assam-rifles-act-2006", "63", "(3)"⟩, ⟨"assam-rifles-act-2006", "62", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"assam-rifles-act-2006", "63", "(3)"⟩, ⟨"assam-rifles-act-2006", "62", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"assam-rifles-act-2006", "124", "(a)"⟩, ⟨"assam-rifles-act-2006", "121", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"assam-rifles-act-2006", "124", "(a)"⟩, ⟨"assam-rifles-act-2006", "121", "(5)"⟩, "sub-section (5)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"assam-rifles-act-2006", "13", "(1)(a)"⟩, ⟨"assam-rifles-act-2006", "13", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"assam-rifles-act-2006", "27", "(a)"⟩, ⟨"assam-rifles-act-2006", "27", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"assam-rifles-act-2006", "29", "(a)"⟩, ⟨"assam-rifles-act-2006", "29", "(d)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"assam-rifles-act-2006", "29", "(a)"⟩, ⟨"assam-rifles-act-2006", "29", "(e)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"assam-rifles-act-2006", "39", "(a)"⟩, ⟨"assam-rifles-act-2006", "39", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"assam-rifles-act-2006", "39", "(a)"⟩, ⟨"assam-rifles-act-2006", "39", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"assam-rifles-act-2006", "63", "(1)"⟩, ⟨"assam-rifles-act-2006", "63", "(c)"⟩, "clause (c) or clause (d)"⟩,
  ⟨⟨"assam-rifles-act-2006", "63", "(1)"⟩, ⟨"assam-rifles-act-2006", "63", "(d)"⟩, "clause (c) or clause (d)"⟩,
  ⟨⟨"assam-rifles-act-2006", "63", "(1)"⟩, ⟨"assam-rifles-act-2006", "63", "(a)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"assam-rifles-act-2006", "63", "(1)"⟩, ⟨"assam-rifles-act-2006", "63", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"assam-rifles-act-2006", "115", "(e)"⟩, ⟨"assam-rifles-act-2006", "39", "(b)"⟩, "clauses (a), (b), (c) and (d) of section 39"⟩,
  ⟨⟨"assam-rifles-act-2006", "115", "(e)"⟩, ⟨"assam-rifles-act-2006", "39", "(c)"⟩, "clauses (a), (b), (c) and (d) of section 39"⟩,
  ⟨⟨"assam-rifles-act-2006", "115", "(e)"⟩, ⟨"assam-rifles-act-2006", "39", "(d)"⟩, "clauses (a), (b), (c) and (d) of section 39"⟩,
  ⟨⟨"assam-rifles-act-2006", "124", "(a)"⟩, ⟨"assam-rifles-act-2006", "122", "(b)"⟩, "clause (b) of section 122"⟩,
  ⟨⟨"assam-rifles-act-2006", "165", "(2)(f)"⟩, ⟨"assam-rifles-act-2006", "13", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 13"⟩,
  ⟨⟨"assam-rifles-act-2006", "165", "(2)(zh)"⟩, ⟨"assam-rifles-act-2006", "122", "(b)"⟩, "clause (b) of section 122"⟩,
  ⟨⟨"assam-rifles-act-2006", "165", "(2)(zp)"⟩, ⟨"assam-rifles-act-2006", "150", "(b)"⟩, "clauses (a) to (c) of section 150"⟩,
  ⟨⟨"assam-rifles-act-2006", "165", "(2)(zp)"⟩, ⟨"assam-rifles-act-2006", "150", "(c)"⟩, "clauses (a) to (c) of section 150"⟩,
  ⟨⟨"assam-rifles-act-2006", "168", "(2)(d)"⟩, ⟨"assam-rifles-act-2006", "168", "(108)"⟩, "clauses 2 and 108"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AssamRiflesAct2006
