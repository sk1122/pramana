import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.FugitiveEconomicOffendersAct2018
import IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008
import IndiaLaw.Corpus.A.PreventionOfCorruptionAct1988
import IndiaLaw.Corpus.A.ProhibitionOfBenamiPropertyTransactionsAct1988

namespace IndiaLaw.Corpus.R.FugitiveEconomicOffendersAct2018
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.FugitiveEconomicOffendersAct2018.index, IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008.index, IndiaLaw.Corpus.A.PreventionOfCorruptionAct1988.index, IndiaLaw.Corpus.A.ProhibitionOfBenamiPropertyTransactionsAct1988.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"fugitive-economic-offenders-act-2018", "2", "(1)(b)"⟩, ⟨"prohibition-of-benami-property-transactions-act-1988", "2", "(8)"⟩, "clauses (8) and (9)"⟩,
  ⟨⟨"fugitive-economic-offenders-act-2018", "2", "(1)(b)"⟩, ⟨"prohibition-of-benami-property-transactions-act-1988", "2", "(9)"⟩, "clauses (8) and (9)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"fugitive-economic-offenders-act-2018", "23", "(2)(c)"⟩, ⟨"fugitive-economic-offenders-act-2018", "6", "(f)"⟩, "clause (f) of section 6"⟩,
  ⟨⟨"fugitive-economic-offenders-act-2018", "23", "(2)(f)"⟩, ⟨"fugitive-economic-offenders-act-2018", "10", "(6)(c)"⟩, "clause (c) of sub-section (6) of section 10"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.FugitiveEconomicOffendersAct2018
