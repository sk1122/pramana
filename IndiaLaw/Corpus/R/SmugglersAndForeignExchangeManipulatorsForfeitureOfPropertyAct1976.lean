import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NarcoticDrugsAndPsychotropicSubstancesAct1985
import IndiaLaw.Corpus.A.SmugglersAndForeignExchangeManipulatorsForfeitureOfPropertyAct1976

namespace IndiaLaw.Corpus.R.SmugglersAndForeignExchangeManipulatorsForfeitureOfPropertyAct1976
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NarcoticDrugsAndPsychotropicSubstancesAct1985.index, IndiaLaw.Corpus.A.SmugglersAndForeignExchangeManipulatorsForfeitureOfPropertyAct1976.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "9", "(2)"⟩, ⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "9", "(3)"⟩, ⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "12", "(1)(b)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "68F", ""⟩, "section 68F, section 68"⟩,
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "12", "(1)(b)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "68", ""⟩, "section 68F, section 68"⟩,
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "12", "(4)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "9", "(1)"⟩, "sub-section (1) of section 9"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "2", "(2)(b)(i)"⟩, ⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "12A", ""⟩, "sub-section (6) of section 12A"⟩,
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "3", "(1)(c)(i)"⟩, ⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "3", "(ii)"⟩, "sub-clauses (i) to (iii)"⟩,
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "3", "(1)(c)(i)"⟩, ⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "3", "(iii)"⟩, "sub-clauses (i) to (iii)"⟩,
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "10", ""⟩, ⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "2", "(2)/expl3"⟩, "Explanation 3 to sub-section (2) of section 2"⟩,
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "10", ""⟩, ⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "10", "(vi)"⟩, "clause (vi)"⟩,
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "12", "(1)(a)"⟩, ⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "9", "(1)"⟩, "sub-section (1) of section 9"⟩,
  ⟨⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "19", "(1)"⟩, ⟨"smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", "9", "(1)"⟩, "sub-section (1) of section 9"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.SmugglersAndForeignExchangeManipulatorsForfeitureOfPropertyAct1976
