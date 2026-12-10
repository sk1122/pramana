import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AirportsEconomicRegulatoryAuthorityOfIndiaAct2008
import IndiaLaw.Corpus.A.BharatiyaVayuyanAdhiniyam2024
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.BharatiyaVayuyanAdhiniyam2024
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AirportsEconomicRegulatoryAuthorityOfIndiaAct2008.index, IndiaLaw.Corpus.A.BharatiyaVayuyanAdhiniyam2024.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"bharatiya-vayuyan-adhiniyam-2024", "18", "(3)(a)"⟩, ⟨"bharatiya-vayuyan-adhiniyam-2024", "18", "(1)(b)"⟩, "clause (a) or clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"bharatiya-vayuyan-adhiniyam-2024", "6", "(1)"⟩, ⟨"bharatiya-vayuyan-adhiniyam-2024", "6", "(i)"⟩, "clauses (i), (j), (o), (ze)"⟩,
  ⟨⟨"bharatiya-vayuyan-adhiniyam-2024", "6", "(1)"⟩, ⟨"bharatiya-vayuyan-adhiniyam-2024", "6", "(j)"⟩, "clauses (i), (j), (o), (ze)"⟩,
  ⟨⟨"bharatiya-vayuyan-adhiniyam-2024", "6", "(1)"⟩, ⟨"bharatiya-vayuyan-adhiniyam-2024", "6", "(o)"⟩, "clauses (i), (j), (o), (ze)"⟩,
  ⟨⟨"bharatiya-vayuyan-adhiniyam-2024", "6", "(1)"⟩, ⟨"bharatiya-vayuyan-adhiniyam-2024", "6", "(ze)"⟩, "clauses (i), (j), (o), (ze)"⟩,
  ⟨⟨"bharatiya-vayuyan-adhiniyam-2024", "15", "(3)"⟩, ⟨"bharatiya-vayuyan-adhiniyam-2024", "15", "(1)(d)"⟩, "clause (c) or clause (d) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.BharatiyaVayuyanAdhiniyam2024
