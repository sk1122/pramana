import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.RegistrationAct1908
import IndiaLaw.Corpus.A.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013

namespace IndiaLaw.Corpus.R.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.RegistrationAct1908.index, IndiaLaw.Corpus.A.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act-2013", "26", "(1)(a)"⟩, ⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act-2013", "11", "(1)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act-2013", "3", "(o)"⟩, ⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act-2013", "2", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 2"⟩,
  ⟨⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act-2013", "3", "(ze)(ii)"⟩, ⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act-2013", "3", "(iii)"⟩, "sub-clause (iii)"⟩,
  ⟨⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act-2013", "12", "(d)"⟩, ⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act-2013", "12", "(e)"⟩, "clauses (a) to (e)"⟩,
  ⟨⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act-2013", "46", "(6)(b)(iii)"⟩, ⟨"right-to-fair-compensation-and-transparency-in-land-acquisition-rehabilitation-and-resettlement-act-2013", "46", "/expl1"⟩, "clause (b) of Explanation to section 46"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013
