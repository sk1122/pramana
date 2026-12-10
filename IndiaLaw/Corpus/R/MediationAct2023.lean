import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArbitrationAndConciliationAct1996
import IndiaLaw.Corpus.A.CommercialCourtsAct2015
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.LegalServicesAuthoritiesAct1987
import IndiaLaw.Corpus.A.MediationAct2023
import IndiaLaw.Corpus.A.MentalHealthcareAct2017
import IndiaLaw.Corpus.A.MotorVehiclesAct1988
import IndiaLaw.Corpus.A.RightsOfPersonsWithDisabilitiesAct2016
import IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997

namespace IndiaLaw.Corpus.R.MediationAct2023
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArbitrationAndConciliationAct1996.index, IndiaLaw.Corpus.A.CommercialCourtsAct2015.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.LegalServicesAuthoritiesAct1987.index, IndiaLaw.Corpus.A.MediationAct2023.index, IndiaLaw.Corpus.A.MentalHealthcareAct2017.index, IndiaLaw.Corpus.A.MotorVehiclesAct1988.index, IndiaLaw.Corpus.A.RightsOfPersonsWithDisabilitiesAct2016.index, IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"mediation-act-2023", "11", "(i)"⟩, ⟨"mediation-act-2023", "10", "(4)(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"mediation-act-2023", "32", "(2)"⟩, ⟨"mediation-act-2023", "32", "(1)(b)"⟩, "clauses (b) or (c)"⟩,
  ⟨⟨"mediation-act-2023", "32", "(2)"⟩, ⟨"mediation-act-2023", "32", "(1)(c)"⟩, "clauses (b) or (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"mediation-act-2023", "5", "(4)"⟩, ⟨"legal-services-authorities-act-1987", "5", "(3)(ii)"⟩, "clauses (ii) and (iii) of sub-section (3)"⟩,
  ⟨⟨"mediation-act-2023", "5", "(4)"⟩, ⟨"legal-services-authorities-act-1987", "5", "(3)(iii)"⟩, "clauses (ii) and (iii) of sub-section (3)"⟩,
  ⟨⟨"mediation-act-2023", "40", "(1)(a)"⟩, ⟨"mediation-act-2023", "40", "(b)"⟩, "clauses (b), (c) and (d)"⟩,
  ⟨⟨"mediation-act-2023", "40", "(1)(a)"⟩, ⟨"mediation-act-2023", "40", "(c)"⟩, "clauses (b), (c) and (d)"⟩,
  ⟨⟨"mediation-act-2023", "40", "(1)(a)"⟩, ⟨"mediation-act-2023", "40", "(d)"⟩, "clauses (b), (c) and (d)"⟩,
  ⟨⟨"mediation-act-2023", "52", "(2)(a)"⟩, ⟨"mediation-act-2023", "8", "(1)"⟩, "sub-section (1) of section 8"⟩,
  ⟨⟨"mediation-act-2023", "52", "(2)(p)"⟩, ⟨"mediation-act-2023", "41", "(f)"⟩, "clause (f) of section 41"⟩,
  ⟨⟨"mediation-act-2023", "64", "(a)"⟩, ⟨"mediation-act-2023", "43D", ""⟩, "section 43D"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.MediationAct2023
