import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.CostAccountantsAct1959
import IndiaLaw.Corpus.A.IndianPartnershipAct1932
import IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008

namespace IndiaLaw.Corpus.R.CostAccountantsAct1959
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.CostAccountantsAct1959.index, IndiaLaw.Corpus.A.IndianPartnershipAct1932.index, IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"cost-accountants-act-1959", "2", "(1)(c)"⟩, ⟨"companies-act-2013", "9", ""⟩, "section 9"⟩,
  ⟨⟨"cost-accountants-act-1959", "4", "(3)"⟩, ⟨"cost-accountants-act-1959", "4", "(1)(ii)"⟩, "clauses (ii), (iii), (iv) and (v)"⟩,
  ⟨⟨"cost-accountants-act-1959", "4", "(3)"⟩, ⟨"cost-accountants-act-1959", "4", "(1)(iii)"⟩, "clauses (ii), (iii), (iv) and (v)"⟩,
  ⟨⟨"cost-accountants-act-1959", "4", "(3)"⟩, ⟨"cost-accountants-act-1959", "4", "(1)(iv)"⟩, "clauses (ii), (iii), (iv) and (v)"⟩,
  ⟨⟨"cost-accountants-act-1959", "4", "(3)"⟩, ⟨"cost-accountants-act-1959", "4", "(1)(v)"⟩, "clauses (ii), (iii), (iv) and (v)"⟩,
  ⟨⟨"cost-accountants-act-1959", "22A", ""⟩, ⟨"chartered-accountants-act-1949", "22A", "(1)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"cost-accountants-act-1959", "2", "(1)(i)"⟩, ⟨"cost-accountants-act-1959", "20B", ""⟩, "section 20B"⟩,
  ⟨⟨"cost-accountants-act-1959", "2", "(1)(iaa)"⟩, ⟨"cost-accountants-act-1959", "2", "(2)(ii)"⟩, "clauses (ii) to (iv) of sub-section (2)"⟩,
  ⟨⟨"cost-accountants-act-1959", "2", "(1)(iaa)"⟩, ⟨"cost-accountants-act-1959", "2", "(2)(iii)"⟩, "clauses (ii) to (iv) of sub-section (2)"⟩,
  ⟨⟨"cost-accountants-act-1959", "2", "(1)(iaa)"⟩, ⟨"cost-accountants-act-1959", "2", "(2)(iv)"⟩, "clauses (ii) to (iv) of sub-section (2)"⟩,
  ⟨⟨"cost-accountants-act-1959", "2", "(1)(ib)"⟩, ⟨"cost-accountants-act-1959", "10B", ""⟩, "sub-section (1) of section 10B"⟩,
  ⟨⟨"cost-accountants-act-1959", "11", ""⟩, ⟨"cost-accountants-act-1959", "9", ""⟩, "sub-section (2) of section 9"⟩,
  ⟨⟨"cost-accountants-act-1959", "11", "(1)"⟩, ⟨"cost-accountants-act-1959", "10A", ""⟩, "section 10A"⟩,
  ⟨⟨"cost-accountants-act-1959", "12", ""⟩, ⟨"cost-accountants-act-1959", "9", ""⟩, "clause (a) of sub-section (2) of section 9"⟩,
  ⟨⟨"cost-accountants-act-1959", "20", "(1)(a)"⟩, ⟨"cost-accountants-act-1959", "8", ""⟩, "section 8"⟩,
  ⟨⟨"cost-accountants-act-1959", "20", "(3)"⟩, ⟨"cost-accountants-act-1959", "20", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"cost-accountants-act-1959", "21A", "(1)(b)"⟩, ⟨"cost-accountants-act-1959", "16", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 16"⟩,
  ⟨⟨"cost-accountants-act-1959", "23", "(1)"⟩, ⟨"cost-accountants-act-1959", "9", ""⟩, "clause (a) of sub-section (2) of section 9"⟩,
  ⟨⟨"cost-accountants-act-1959", "38A", "(2)(a)"⟩, ⟨"cost-accountants-act-1959", "9", ""⟩, "sub-section (2) of section 9"⟩,
  ⟨⟨"cost-accountants-act-1959", "38A", "(2)(b)"⟩, ⟨"cost-accountants-act-1959", "10B", ""⟩, "sub-section (5) of section 10B"⟩,
  ⟨⟨"cost-accountants-act-1959", "38A", "(2)(c)"⟩, ⟨"cost-accountants-act-1959", "21", "(7)"⟩, "sub-section (7), of section 21"⟩,
  ⟨⟨"cost-accountants-act-1959", "38A", "(2)(d)"⟩, ⟨"cost-accountants-act-1959", "21A", "(7)"⟩, "sub-section (7), of section 21A"⟩,
  ⟨⟨"cost-accountants-act-1959", "38A", "(2)(da)"⟩, ⟨"cost-accountants-act-1959", "21B", "(7)"⟩, "sub-section (7), of section 21B"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(s)"⟩, ⟨"cost-accountants-act-1959", "6", "(3)"⟩, "sub-section (3) of section 6"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(sa)"⟩, ⟨"cost-accountants-act-1959", "15", "(2)(e)"⟩, "clause (e) of sub-section (2) of section 15"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(sc)"⟩, ⟨"cost-accountants-act-1959", "18", "(5)"⟩, "sub-section (5), of section 18"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(se)"⟩, ⟨"cost-accountants-act-1959", "20A", ""⟩, "section 20A"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(sf)"⟩, ⟨"cost-accountants-act-1959", "20B", ""⟩, "sub-section (3), of section 20B"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(sg)"⟩, ⟨"cost-accountants-act-1959", "21", "(9)"⟩, "sub-section (9) of section 21"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(sh)"⟩, ⟨"cost-accountants-act-1959", "39", "(1)(a)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(sh)"⟩, ⟨"cost-accountants-act-1959", "39", "(1)(b)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(sh)"⟩, ⟨"cost-accountants-act-1959", "39", "(1)(c)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(sh)"⟩, ⟨"cost-accountants-act-1959", "21A", "(8)"⟩, "sub-section (8), of section 21A"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(si)"⟩, ⟨"cost-accountants-act-1959", "39", "(1)(a)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(si)"⟩, ⟨"cost-accountants-act-1959", "39", "(1)(b)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(si)"⟩, ⟨"cost-accountants-act-1959", "39", "(1)(c)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"cost-accountants-act-1959", "39", "(2)(si)"⟩, ⟨"cost-accountants-act-1959", "21B", "(8)"⟩, "sub-section (8), of section 21B"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 11 := by decide +kernel

end IndiaLaw.Corpus.R.CostAccountantsAct1959
