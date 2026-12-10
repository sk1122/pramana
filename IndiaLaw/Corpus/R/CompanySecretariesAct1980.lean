import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.IndianPartnershipAct1932
import IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008

namespace IndiaLaw.Corpus.R.CompanySecretariesAct1980
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.IndianPartnershipAct1932.index, IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"company-secretaries-act-1980", "2", "(1)(jj)"⟩, ⟨"company-secretaries-act-1980", "19", "(2)(b)"⟩, "clauses (b) to (f) of sub-section (2)"⟩,
  ⟨⟨"company-secretaries-act-1980", "2", "(1)(jj)"⟩, ⟨"company-secretaries-act-1980", "19", "(2)(c)"⟩, "clauses (b) to (f) of sub-section (2)"⟩,
  ⟨⟨"company-secretaries-act-1980", "2", "(1)(jj)"⟩, ⟨"company-secretaries-act-1980", "19", "(2)(d)"⟩, "clauses (b) to (f) of sub-section (2)"⟩,
  ⟨⟨"company-secretaries-act-1980", "22A", ""⟩, ⟨"chartered-accountants-act-1949", "22A", "(1)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"company-secretaries-act-1980", "2", "(1)(j)"⟩, ⟨"company-secretaries-act-1980", "20B", ""⟩, "section 20B"⟩,
  ⟨⟨"company-secretaries-act-1980", "2", "(1)(jj)"⟩, ⟨"company-secretaries-act-1980", "2", "(2)(e)"⟩, "clauses (b) to (f) of sub-section (2)"⟩,
  ⟨⟨"company-secretaries-act-1980", "2", "(1)(jj)"⟩, ⟨"company-secretaries-act-1980", "2", "(2)(f)"⟩, "clauses (b) to (f) of sub-section (2)"⟩,
  ⟨⟨"company-secretaries-act-1980", "20", "(2)"⟩, ⟨"company-secretaries-act-1980", "20", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"company-secretaries-act-1980", "38A", "(2)(c)"⟩, ⟨"company-secretaries-act-1980", "21", "(7)"⟩, "sub-section (7), of section 21"⟩,
  ⟨⟨"company-secretaries-act-1980", "38A", "(2)(d)"⟩, ⟨"company-secretaries-act-1980", "21A", "(7)"⟩, "sub-section (7), of section 21A"⟩,
  ⟨⟨"company-secretaries-act-1980", "38A", "(2)(da)"⟩, ⟨"company-secretaries-act-1980", "21B", "(7)"⟩, "sub-section (7), of section 21B"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(d)"⟩, ⟨"company-secretaries-act-1980", "19", "(4)"⟩, "sub-section (4) of section 19"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(ma)"⟩, ⟨"company-secretaries-act-1980", "39", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(o)"⟩, ⟨"company-secretaries-act-1980", "19", "(2)(e)"⟩, "clause (e) of sub-section (2) of section 19"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(p)"⟩, ⟨"company-secretaries-act-1980", "20A", ""⟩, "section 20A"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(pa)"⟩, ⟨"company-secretaries-act-1980", "20B", ""⟩, "sub-section (3), of section 20B"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(pb)"⟩, ⟨"company-secretaries-act-1980", "21", "(9)"⟩, "sub-section (9) of section 21"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(pc)"⟩, ⟨"company-secretaries-act-1980", "39", "(1)(a)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(pc)"⟩, ⟨"company-secretaries-act-1980", "39", "(1)(b)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(pc)"⟩, ⟨"company-secretaries-act-1980", "39", "(1)(c)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(pd)"⟩, ⟨"company-secretaries-act-1980", "39", "(1)(a)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(pd)"⟩, ⟨"company-secretaries-act-1980", "39", "(1)(b)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(pd)"⟩, ⟨"company-secretaries-act-1980", "39", "(1)(c)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"company-secretaries-act-1980", "39", "(2)(pd)"⟩, ⟨"company-secretaries-act-1980", "21B", "(8)"⟩, "sub-section (8) of section 21B"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.CompanySecretariesAct1980
