import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.IndianPartnershipAct1932
import IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008

namespace IndiaLaw.Corpus.R.CharteredAccountantsAct1949
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.IndianPartnershipAct1932.index, IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"chartered-accountants-act-1949", "2", "(1)(g)"⟩, ⟨"chartered-accountants-act-1949", "20B", ""⟩, "section 20B"⟩,
  ⟨⟨"chartered-accountants-act-1949", "2", "(1)(haa)"⟩, ⟨"chartered-accountants-act-1949", "2", "(2)(ii)"⟩, "clauses (ii) to (iv) of sub-section (2)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "2", "(1)(haa)"⟩, ⟨"chartered-accountants-act-1949", "2", "(2)(iii)"⟩, "clauses (ii) to (iv) of sub-section (2)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "2", "(1)(haa)"⟩, ⟨"chartered-accountants-act-1949", "2", "(2)(iv)"⟩, "clauses (ii) to (iv) of sub-section (2)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "9", "(3)"⟩, ⟨"chartered-accountants-act-1949", "9", "(2)(a)"⟩, "clause (a) of sub-section (2)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "9", "(4)"⟩, ⟨"chartered-accountants-act-1949", "9", "(2)(a)"⟩, "clause (a) of sub-section (2)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "10A", ""⟩, ⟨"chartered-accountants-act-1949", "9", "(2)(a)"⟩, "clause (a) of sub-section (2) of section 9"⟩,
  ⟨⟨"chartered-accountants-act-1949", "16", "(1)"⟩, ⟨"chartered-accountants-act-1949", "16", "(b)"⟩, "clauses (b) and (c)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "16", "(1)"⟩, ⟨"chartered-accountants-act-1949", "16", "(c)"⟩, "clauses (b) and (c)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "16", "(1)"⟩, ⟨"chartered-accountants-act-1949", "16", "(f)"⟩, "clause (f)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "20", "(2)"⟩, ⟨"chartered-accountants-act-1949", "20", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "20", "(3)"⟩, ⟨"chartered-accountants-act-1949", "20", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "23", "(1)"⟩, ⟨"chartered-accountants-act-1949", "9", "(2)(a)"⟩, "clause (a) of sub-section (2) of section 9"⟩,
  ⟨⟨"chartered-accountants-act-1949", "27", "(1)"⟩, ⟨"chartered-accountants-act-1949", "27", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "29A", "(2)(c)"⟩, ⟨"chartered-accountants-act-1949", "21", "(7)"⟩, "sub-section (7), of section 21"⟩,
  ⟨⟨"chartered-accountants-act-1949", "29A", "(2)(d)"⟩, ⟨"chartered-accountants-act-1949", "21A", "(7)"⟩, "sub-section (7), of section 21A"⟩,
  ⟨⟨"chartered-accountants-act-1949", "29A", "(2)(da)"⟩, ⟨"chartered-accountants-act-1949", "21B", "(7)"⟩, "sub-section (7), of section 21B"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(h)"⟩, ⟨"chartered-accountants-act-1949", "30", "(j)"⟩, "clause (j)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(rb)"⟩, ⟨"chartered-accountants-act-1949", "15", "(2)(f)"⟩, "clause (f) of sub-section (2) of section 15"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(rf)"⟩, ⟨"chartered-accountants-act-1949", "20A", ""⟩, "section 20A"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(rg)"⟩, ⟨"chartered-accountants-act-1949", "20B", ""⟩, "sub-section (3), of section 20B"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(rh)"⟩, ⟨"chartered-accountants-act-1949", "21", "(9)"⟩, "sub-section (9) of section 21"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(ri)"⟩, ⟨"chartered-accountants-act-1949", "30", "(1)(a)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(ri)"⟩, ⟨"chartered-accountants-act-1949", "30", "(1)(b)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(ri)"⟩, ⟨"chartered-accountants-act-1949", "30", "(1)(c)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(rj)"⟩, ⟨"chartered-accountants-act-1949", "30", "(1)(a)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(rj)"⟩, ⟨"chartered-accountants-act-1949", "30", "(1)(b)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(rj)"⟩, ⟨"chartered-accountants-act-1949", "30", "(1)(c)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"chartered-accountants-act-1949", "30", "(2)(rj)"⟩, ⟨"chartered-accountants-act-1949", "21B", "(8)"⟩, "sub-section (8), of section 21B"⟩,
  ⟨⟨"chartered-accountants-act-1949", "33", "(i)"⟩, ⟨"chartered-accountants-act-1949", "33", "(ii)"⟩, "clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.CharteredAccountantsAct1949
