import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralVigilanceCommissionAct2003
import IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946
import IndiaLaw.Corpus.A.LokpalAndLokayuktasAct2013

namespace IndiaLaw.Corpus.R.CentralVigilanceCommissionAct2003
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralVigilanceCommissionAct2003.index, IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946.index, IndiaLaw.Corpus.A.LokpalAndLokayuktasAct2013.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"central-vigilance-commission-act-2003", "3", "(3)(a)"⟩, ⟨"central-vigilance-commission-act-2003", "3", "(2)(b)"⟩, "clause (a) or clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-vigilance-commission-act-2003", "20", "(2)(b)"⟩, ⟨"central-vigilance-commission-act-2003", "11", "(f)"⟩, "clause (f) of section 11"⟩,
  ⟨⟨"central-vigilance-commission-act-2003", "26", "(2)"⟩, ⟨"central-vigilance-commission-act-2003", "4A", ""⟩, "sub-section (1) of section 4A"⟩,
  ⟨⟨"central-vigilance-commission-act-2003", "26", "(1)"⟩, ⟨"central-vigilance-commission-act-2003", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"central-vigilance-commission-act-2003", "26", "(2)"⟩, ⟨"central-vigilance-commission-act-2003", "7", "/expl1"⟩, "clause (c) of the Explanation to section 7"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.CentralVigilanceCommissionAct2003
