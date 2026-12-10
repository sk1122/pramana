import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.CantonmentsAct2006
import IndiaLaw.Corpus.A.GovernmentBuildingsAct1899
import IndiaLaw.Corpus.A.PreventionOfCorruptionAct1988
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.CantonmentsAct2006
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.CantonmentsAct2006.index, IndiaLaw.Corpus.A.GovernmentBuildingsAct1899.index, IndiaLaw.Corpus.A.PreventionOfCorruptionAct1988.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"cantonments-act-2006", "14", "(1)(a)"⟩, ⟨"cantonments-act-2006", "12", "(3)(b)"⟩, "clauses (b) and (f) of sub-section (3)"⟩,
  ⟨⟨"cantonments-act-2006", "14", "(1)(a)"⟩, ⟨"cantonments-act-2006", "12", "(3)(f)"⟩, "clauses (b) and (f) of sub-section (3)"⟩,
  ⟨⟨"cantonments-act-2006", "14", "(1)(a)"⟩, ⟨"cantonments-act-2006", "12", "(4)(b)"⟩, "clauses (b) and (f) of sub-section (4)"⟩,
  ⟨⟨"cantonments-act-2006", "14", "(1)(a)"⟩, ⟨"cantonments-act-2006", "12", "(4)(f)"⟩, "clauses (b) and (f) of sub-section (4)"⟩,
  ⟨⟨"cantonments-act-2006", "237", ""⟩, ⟨"cantonments-act-2006", "248", "(1)"⟩, "sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"cantonments-act-2006", "14", "(1)(a)"⟩, ⟨"cantonments-act-2006", "18", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 18"⟩,
  ⟨⟨"cantonments-act-2006", "19", "(2)"⟩, ⟨"cantonments-act-2006", "19", "(3)(a)"⟩, "clause (a) of sub-section (3)"⟩,
  ⟨⟨"cantonments-act-2006", "25", "(1)"⟩, ⟨"cantonments-act-2006", "21", "(1)(d)"⟩, "clause (c) and clause (d) of sub-section (1) of section 21"⟩,
  ⟨⟨"cantonments-act-2006", "28", "(2)(i)"⟩, ⟨"cantonments-act-2006", "28", "(iv)"⟩, "clause (iv)"⟩,
  ⟨⟨"cantonments-act-2006", "28", "(3)"⟩, ⟨"cantonments-act-2006", "28", "(iv)"⟩, "clause (iv)"⟩,
  ⟨⟨"cantonments-act-2006", "29", "(3)(c)"⟩, ⟨"cantonments-act-2006", "29", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"cantonments-act-2006", "30", "(2)"⟩, ⟨"cantonments-act-2006", "29", "(3)(g)"⟩, "clause (g) of sub-section (3) of section 29"⟩,
  ⟨⟨"cantonments-act-2006", "35", "(1)"⟩, ⟨"cantonments-act-2006", "35", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"cantonments-act-2006", "35", "(2)"⟩, ⟨"cantonments-act-2006", "34", "(1)(c)"⟩, "clause (c) or clause (d) of sub-section (1) of section 34"⟩,
  ⟨⟨"cantonments-act-2006", "35", "(2)"⟩, ⟨"cantonments-act-2006", "34", "(1)(d)"⟩, "clause (c) or clause (d) of sub-section (1) of section 34"⟩,
  ⟨⟨"cantonments-act-2006", "47", "(1)"⟩, ⟨"cantonments-act-2006", "48", "(1)(e)"⟩, "clause (e) of sub-section (1) of section 48"⟩,
  ⟨⟨"cantonments-act-2006", "48", "(2)"⟩, ⟨"cantonments-act-2006", "48", "(1)(e)"⟩, "clause (e) of sub-section (1)"⟩,
  ⟨⟨"cantonments-act-2006", "60", "(2)(a)"⟩, ⟨"cantonments-act-2006", "60", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"cantonments-act-2006", "67", "(f)"⟩, ⟨"cantonments-act-2006", "67", "(g)"⟩, "clause (g)"⟩,
  ⟨⟨"cantonments-act-2006", "232", "(2)"⟩, ⟨"cantonments-act-2006", "232", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"cantonments-act-2006", "237", ""⟩, ⟨"cantonments-act-2006", "237", "(2)"⟩, "sub-section (2) of the said section"⟩,
  ⟨⟨"cantonments-act-2006", "247", "(a)"⟩, ⟨"cantonments-act-2006", "58", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 58"⟩,
  ⟨⟨"cantonments-act-2006", "248", "(2)"⟩, ⟨"cantonments-act-2006", "58", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 58"⟩,
  ⟨⟨"cantonments-act-2006", "348", "(d)"⟩, ⟨"cantonments-act-2006", "348", "(26)"⟩, "clause (26)"⟩,
  ⟨⟨"cantonments-act-2006", "353", "(1)"⟩, ⟨"cantonments-act-2006", "290", "(5)(b)"⟩, "clause (b) of sub-section (5) of section 290"⟩,
  ⟨⟨"cantonments-act-2006", "360", "(2)(g)(i)"⟩, ⟨"cantonments-act-2006", "360", "(239)"⟩, "clauses 239, 248, 249, 253 and 257"⟩,
  ⟨⟨"cantonments-act-2006", "360", "(2)(g)(i)"⟩, ⟨"cantonments-act-2006", "360", "(248)"⟩, "clauses 239, 248, 249, 253 and 257"⟩,
  ⟨⟨"cantonments-act-2006", "360", "(2)(g)(i)"⟩, ⟨"cantonments-act-2006", "360", "(249)"⟩, "clauses 239, 248, 249, 253 and 257"⟩,
  ⟨⟨"cantonments-act-2006", "360", "(2)(g)(i)"⟩, ⟨"cantonments-act-2006", "360", "(253)"⟩, "clauses 239, 248, 249, 253 and 257"⟩,
  ⟨⟨"cantonments-act-2006", "360", "(2)(g)(i)"⟩, ⟨"cantonments-act-2006", "360", "(257)"⟩, "clauses 239, 248, 249, 253 and 257"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CantonmentsAct2006
