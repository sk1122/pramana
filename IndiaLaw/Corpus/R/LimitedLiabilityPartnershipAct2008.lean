import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AdvocatesAct1961
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.IndianPartnershipAct1932
import IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992

namespace IndiaLaw.Corpus.R.LimitedLiabilityPartnershipAct2008
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AdvocatesAct1961.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.IndianPartnershipAct1932.index, IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"limited-liability-partnership-act-2008", "7", "(6)"⟩, ⟨"companies-act-2013", "153", ""⟩, "sections 153 to 159"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "7", "(6)"⟩, ⟨"companies-act-2013", "154", ""⟩, "sections 153 to 159"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "7", "(6)"⟩, ⟨"companies-act-2013", "155", ""⟩, "sections 153 to 159"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "7", "(6)"⟩, ⟨"companies-act-2013", "156", ""⟩, "sections 153 to 159"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "7", "(6)"⟩, ⟨"companies-act-2013", "157", ""⟩, "sections 153 to 159"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "7", "(6)"⟩, ⟨"companies-act-2013", "158", ""⟩, "sections 153 to 159"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "7", "(6)"⟩, ⟨"companies-act-2013", "159", ""⟩, "sections 153 to 159"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "12", "(3)"⟩, ⟨"limited-liability-partnership-act-2008", "11", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "17", "(2)"⟩, ⟨"limited-liability-partnership-act-2008", "16", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "17", "(3)"⟩, ⟨"limited-liability-partnership-act-2008", "16", "(1)"⟩, "sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"limited-liability-partnership-act-2008", "2", "(1)(b)"⟩, ⟨"advocates-act-1961", "2", ""⟩, "clause (a) of sub-section (1) of section 2 of the Advocates Act, 1961"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "2", "(1)(c)"⟩, ⟨"companies-act-2013", "410", ""⟩, "section 410 of the Companies Act, 2013"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "2", "(1)(u)"⟩, ⟨"companies-act-2013", "408", ""⟩, "section 408 of the Companies Act, 2013"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "11", "(3)"⟩, ⟨"limited-liability-partnership-act-2008", "11", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "12", "(1)"⟩, ⟨"limited-liability-partnership-act-2008", "11", "(1)(c)"⟩, "clauses (b) and (c) of sub-section (1) of section 11"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "12", "(2)"⟩, ⟨"limited-liability-partnership-act-2008", "11", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 11"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "17", "(a)"⟩, ⟨"limited-liability-partnership-act-2008", "17", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "51", ""⟩, ⟨"limited-liability-partnership-act-2008", "43", "(3)(c)(i)"⟩, "sub-clause (i) or sub-clause (ii) of clause (c) of sub-section (3) of section 43"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "51", ""⟩, ⟨"limited-liability-partnership-act-2008", "43", "(3)(c)(ii)"⟩, "sub-clause (i) or sub-clause (ii) of clause (c) of sub-section (3) of section 43"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "53", "(3)"⟩, ⟨"limited-liability-partnership-act-2008", "53", "(1)(c)(i)"⟩, "sub-clause (i) of clause (c) of sub-section (1)"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "67A", "(2)(a)"⟩, ⟨"companies-act-2013", "435", ""⟩, "section 435 of the Companies Act, 2013"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "77", "(i)"⟩, ⟨"limited-liability-partnership-act-2008", "67A", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 67A"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "79", "(2)(a)"⟩, ⟨"limited-liability-partnership-act-2008", "2", "(ta)(ii)"⟩, "sub-clauses (i) and (ii) of clause (ta) of section 2"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "79", "(2)(e)"⟩, ⟨"limited-liability-partnership-act-2008", "11", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 11"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "79", "(2)(l)"⟩, ⟨"limited-liability-partnership-act-2008", "18", "(1)"⟩, "sub-section (1) of section 18"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "79", "(2)(o)"⟩, ⟨"limited-liability-partnership-act-2008", "25", "(3)(c)"⟩, "clauses (a), (b) and (c) of sub-section (3) of section 25"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "79", "(2)(z)"⟩, ⟨"limited-liability-partnership-act-2008", "49", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 49"⟩,
  ⟨⟨"limited-liability-partnership-act-2008", "87", "(2)(a)"⟩, ⟨"companies-act-2013", "3", "(1)(iii)"⟩, "clause (iii) of sub-section (1) of section 3 of the Companies Act, 2013"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 4 := by decide +kernel

end IndiaLaw.Corpus.R.LimitedLiabilityPartnershipAct2008
