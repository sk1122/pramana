import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957
import IndiaLaw.Corpus.A.EnemyPropertyAct1968
import IndiaLaw.Corpus.A.NewDelhiMunicipalCouncilAct1994
import IndiaLaw.Corpus.A.PublicPremisesEvictionOfUnauthorisedOccupantsAct1971
import IndiaLaw.Corpus.A.PunjabReorganisationAct1966

namespace IndiaLaw.Corpus.R.PublicPremisesEvictionOfUnauthorisedOccupantsAct1971
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957.index, IndiaLaw.Corpus.A.EnemyPropertyAct1968.index, IndiaLaw.Corpus.A.NewDelhiMunicipalCouncilAct1994.index, IndiaLaw.Corpus.A.PublicPremisesEvictionOfUnauthorisedOccupantsAct1971.index, IndiaLaw.Corpus.A.PunjabReorganisationAct1966.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "5", "(1)"⟩, ⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "4", "(1A)"⟩, "sub-section (1) or sub-section (1A)"⟩,
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "14", ""⟩, ⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "7", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "15", "(a)"⟩, ⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "7", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "15", "(a)"⟩, ⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "7", "(2A)"⟩, "sub-section (2A)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "2", "(fa)(i)"⟩, ⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "2", "(2)"⟩, "sub-clause (2)"⟩,
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "2", "(fa)(i)"⟩, ⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "2", "(3)"⟩, "sub-clause (3)"⟩,
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "3", "(a)"⟩, ⟨"enemy-property-act-1968", "2", "(e)(4)"⟩, "sub-clause (4) of clause (e) of section 2"⟩,
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "5", "(1)"⟩, ⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "4", "(2)(b)(ii)"⟩, "sub-clause (ii) of clause (b) of sub-section (2) of section 4"⟩,
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "11A", "(i)(a)"⟩, ⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "2", "(e)(1)"⟩, "sub-clause (1) of clause (e) of section 2"⟩,
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "11A", "(i)(b)"⟩, ⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "2", "(e)(2)"⟩, "sub-clause (2) of clause (e) of section 2"⟩,
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "13", "(2)"⟩, ⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "2A", ""⟩, "section (2A) of section 7"⟩,
  ⟨⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "14", ""⟩, ⟨"public-premises-eviction-of-unauthorised-occupants-act-1971", "14", "(2A)"⟩, "sub-section (2A) of that section"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.PublicPremisesEvictionOfUnauthorisedOccupantsAct1971
