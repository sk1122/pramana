import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.IndianSuccessionAct1925
import IndiaLaw.Corpus.A.InsuranceAct1938
import IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999
import IndiaLaw.Corpus.A.ManoeuvresFieldFiringAndArtilleryPracticeAct1938
import IndiaLaw.Corpus.A.MotorVehiclesAct1988
import IndiaLaw.Corpus.A.NarcoticDrugsAndPsychotropicSubstancesAct1985
import IndiaLaw.Corpus.A.RoadTransportCorporationsAct1950

namespace IndiaLaw.Corpus.R.MotorVehiclesAct1988
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.IndianSuccessionAct1925.index, IndiaLaw.Corpus.A.InsuranceAct1938.index, IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999.index, IndiaLaw.Corpus.A.ManoeuvresFieldFiringAndArtilleryPracticeAct1938.index, IndiaLaw.Corpus.A.MotorVehiclesAct1988.index, IndiaLaw.Corpus.A.NarcoticDrugsAndPsychotropicSubstancesAct1985.index, IndiaLaw.Corpus.A.RoadTransportCorporationsAct1950.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"motor-vehicles-act-1988", "74", "(2)(xiii)"⟩, ⟨"motor-vehicles-act-1988", "73", "(a)"⟩, "clause (a)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"motor-vehicles-act-1988", "20", "(3)(a)"⟩, ⟨"motor-vehicles-act-1988", "20", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "20", "(3)(a)"⟩, ⟨"motor-vehicles-act-1988", "20", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "27", "(n)"⟩, ⟨"motor-vehicles-act-1988", "19", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 19"⟩,
  ⟨⟨"motor-vehicles-act-1988", "53", "(1)(a)(i)"⟩, ⟨"motor-vehicles-act-1988", "53", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "64", "(ob)"⟩, ⟨"motor-vehicles-act-1988", "63", "(2)"⟩, "sub-section (1) and sub-section (2) of section 63"⟩,
  ⟨⟨"motor-vehicles-act-1988", "67", "(2)"⟩, ⟨"motor-vehicles-act-1988", "67", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "71", "(2)"⟩, ⟨"motor-vehicles-act-1988", "71", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "71", "(2)"⟩, ⟨"motor-vehicles-act-1988", "71", "(b)"⟩, "sub-clause (b)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "71", "(2)"⟩, ⟨"motor-vehicles-act-1988", "71", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "71", "(2)(iii)"⟩, ⟨"motor-vehicles-act-1988", "71", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "74", "(1)"⟩, ⟨"motor-vehicles-act-1988", "74", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "80", "(2)"⟩, ⟨"motor-vehicles-act-1988", "71", "(3)(a)"⟩, "clause (a) of sub-section (3) of section 71"⟩,
  ⟨⟨"motor-vehicles-act-1988", "80", "(2)"⟩, ⟨"motor-vehicles-act-1988", "74", "(3)(a)"⟩, "clause (a) of sub-section (3) of section 74"⟩,
  ⟨⟨"motor-vehicles-act-1988", "81", "(5)"⟩, ⟨"motor-vehicles-act-1988", "87", "(d)"⟩, "clause (d) of section 87"⟩,
  ⟨⟨"motor-vehicles-act-1988", "86", "(5)"⟩, ⟨"motor-vehicles-act-1988", "86", "(1)(b)"⟩, "clause (a) or clause (b) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "86", "(5)"⟩, ⟨"motor-vehicles-act-1988", "86", "(1)(e)"⟩, "clause (a) or clause (b) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "88", "(9)"⟩, ⟨"motor-vehicles-act-1988", "88", "(14)"⟩, "sub-section (14)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "88", "(9)"⟩, ⟨"motor-vehicles-act-1988", "87", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 87"⟩,
  ⟨⟨"motor-vehicles-act-1988", "88", "(12)"⟩, ⟨"motor-vehicles-act-1988", "88", "(14)"⟩, "sub-section (14)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "88", "(12)"⟩, ⟨"motor-vehicles-act-1988", "87", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 87"⟩,
  ⟨⟨"motor-vehicles-act-1988", "103", "(5)(ii)"⟩, ⟨"motor-vehicles-act-1988", "103", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "139", "(4)(a)(i)"⟩, ⟨"motor-vehicles-act-1988", "139", "(1)(c)"⟩, "clause (b) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "150", "(1)"⟩, ⟨"motor-vehicles-act-1988", "147", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 147"⟩,
  ⟨⟨"motor-vehicles-act-1988", "150", "(4)"⟩, ⟨"motor-vehicles-act-1988", "147", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 147"⟩,
  ⟨⟨"motor-vehicles-act-1988", "151", "(3)"⟩, ⟨"motor-vehicles-act-1988", "151", "(1)(b)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "152", "(1)"⟩, ⟨"motor-vehicles-act-1988", "147", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 147"⟩,
  ⟨⟨"motor-vehicles-act-1988", "153", "(1)"⟩, ⟨"motor-vehicles-act-1988", "147", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 147"⟩,
  ⟨⟨"motor-vehicles-act-1988", "164C", "(2)(w)"⟩, ⟨"motor-vehicles-act-1988", "164B", "(3)(d)"⟩, "clause (d) of sub-section (3) of section 164B"⟩,
  ⟨⟨"motor-vehicles-act-1988", "164C", "(2)(y)"⟩, ⟨"motor-vehicles-act-1988", "164B", "(6)(c)"⟩, "clause (c) of sub-section (6) of section 164B"⟩,
  ⟨⟨"motor-vehicles-act-1988", "185", "(a)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(xxiii)"⟩, "clause (xiv) and clause (xxiii) of section 2 of the Narcotic Drugs and Psychotropic Substances Act, 1985"⟩,
  ⟨⟨"motor-vehicles-act-1988", "200", "(1)"⟩, ⟨"motor-vehicles-act-1988", "184", "/expl1"⟩, "clause (c) of the Explanation to section 184"⟩,
  ⟨⟨"motor-vehicles-act-1988", "208", "(1)(i)(a)"⟩, ⟨"motor-vehicles-act-1988", "208", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"motor-vehicles-act-1988", "212", "(4)"⟩, ⟨"motor-vehicles-act-1988", "163A", ""⟩, "sub-section (4) of section 163A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.MotorVehiclesAct1988
