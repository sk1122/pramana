import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.GeographicalIndicationsOfGoodsRegistrationAndProtectionAct1999
import IndiaLaw.Corpus.A.TradeMarksAct1999

namespace IndiaLaw.Corpus.R.GeographicalIndicationsOfGoodsRegistrationAndProtectionAct1999
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.GeographicalIndicationsOfGoodsRegistrationAndProtectionAct1999.index, IndiaLaw.Corpus.A.TradeMarksAct1999.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "87", "(2)(j)"⟩, ⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "18", "(4)"⟩, "sub-section (4)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "6", "(2)"⟩, ⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "46", "(1)"⟩, ⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "40", "(b)"⟩, "clause (a) or clause (b) or clause (c) of that section"⟩,
  ⟨⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "46", "(1)"⟩, ⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "40", "(c)"⟩, "clause (a) or clause (b) or clause (c) of that section"⟩,
  ⟨⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "50", "(1)"⟩, ⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "42", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 42"⟩,
  ⟨⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "66", "(2)"⟩, ⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "66", "(1)(b)"⟩, "clauses (a) and (b) of sub-section (1)"⟩,
  ⟨⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "87", "(2)(d)"⟩, ⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "11", "(2)(f)"⟩, "clause (f) of sub-section (2) of section 11"⟩,
  ⟨⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "87", "(2)(i)"⟩, ⟨"geographical-indications-of-goods-registration-and-protection-act-1999", "87", "(4)"⟩, "sub-section (4)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.GeographicalIndicationsOfGoodsRegistrationAndProtectionAct1999
