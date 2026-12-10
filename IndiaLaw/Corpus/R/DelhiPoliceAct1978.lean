import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArmsAct1959
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.DelhiPoliceAct1978
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.PreventionOfCrueltyToAnimalsAct1960
import IndiaLaw.Corpus.A.PunjabLawsAct1872

namespace IndiaLaw.Corpus.R.DelhiPoliceAct1978
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArmsAct1959.index, IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.DelhiPoliceAct1978.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.PreventionOfCrueltyToAnimalsAct1960.index, IndiaLaw.Corpus.A.PunjabLawsAct1872.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"delhi-police-act-1978", "50", "(4)"⟩, ⟨"delhi-police-act-1978", "124", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"delhi-police-act-1978", "110", "(b)"⟩, ⟨"delhi-police-act-1978", "110", "(a)(i)"⟩, "clause (i), (j)"⟩,
  ⟨⟨"delhi-police-act-1978", "110", "(b)"⟩, ⟨"delhi-police-act-1978", "28", "(1)(j)"⟩, "clause (i), (j)"⟩,
  ⟨⟨"delhi-police-act-1978", "110", "(ba)"⟩, ⟨"delhi-police-act-1978", "28", "(1)(d)"⟩, "clause (d), (h)"⟩,
  ⟨⟨"delhi-police-act-1978", "110", "(ba)"⟩, ⟨"delhi-police-act-1978", "28", "(1)(h)"⟩, "clause (d), (h)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"delhi-police-act-1978", "5", "(a)"⟩, ⟨"delhi-police-act-1978", "5", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"delhi-police-act-1978", "32", "(1)(a)(ii)"⟩, ⟨"delhi-police-act-1978", "32", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"delhi-police-act-1978", "37", "(3)"⟩, ⟨"general-clauses-act-1897", "23", "(3)"⟩, "clause (3) of that section"⟩,
  ⟨⟨"delhi-police-act-1978", "48", "(a)"⟩, ⟨"arms-act-1959", "26", ""⟩, "section 25, section 26, section 27, section 28 or section 29 of the Arms Act, 1959"⟩,
  ⟨⟨"delhi-police-act-1978", "48", "(a)"⟩, ⟨"arms-act-1959", "27", ""⟩, "section 25, section 26, section 27, section 28 or section 29 of the Arms Act, 1959"⟩,
  ⟨⟨"delhi-police-act-1978", "48", "(a)"⟩, ⟨"arms-act-1959", "28", ""⟩, "section 25, section 26, section 27, section 28 or section 29 of the Arms Act, 1959"⟩,
  ⟨⟨"delhi-police-act-1978", "48", "(a)"⟩, ⟨"arms-act-1959", "29", ""⟩, "section 25, section 26, section 27, section 28 or section 29 of the Arms Act, 1959"⟩,
  ⟨⟨"delhi-police-act-1978", "73", "(1)"⟩, ⟨"prevention-of-cruelty-to-animals-act-1960", "11", ""⟩, "sub-section (1) of section 11"⟩,
  ⟨⟨"delhi-police-act-1978", "73", "(1)"⟩, ⟨"prevention-of-cruelty-to-animals-act-1960", "12", ""⟩, "section 12 of the Prevention of Cruelty to Animals Act, 1960"⟩,
  ⟨⟨"delhi-police-act-1978", "73", "(1)(a)"⟩, ⟨"prevention-of-cruelty-to-animals-act-1960", "35", ""⟩, "section 35 of the said Act"⟩,
  ⟨⟨"delhi-police-act-1978", "74", ""⟩, ⟨"prevention-of-cruelty-to-animals-act-1960", "35", ""⟩, "section 35 of the Prevention of Cruelty to Animals Act, 1960"⟩,
  ⟨⟨"delhi-police-act-1978", "76", ""⟩, ⟨"prevention-of-cruelty-to-animals-act-1960", "76", ""⟩, "sub-sections (3) to (7)"⟩,
  ⟨⟨"delhi-police-act-1978", "76", ""⟩, ⟨"prevention-of-cruelty-to-animals-act-1960", "35", ""⟩, "section 35 of the Prevention of Cruelty to Animals Act, 1960"⟩,
  ⟨⟨"delhi-police-act-1978", "110", ""⟩, ⟨"delhi-police-act-1978", "112", ""⟩, "section 112"⟩,
  ⟨⟨"delhi-police-act-1978", "110", "(b)"⟩, ⟨"delhi-police-act-1978", "110", "(s)(ii)"⟩, "sub-clause (ii) of clause (s)"⟩,
  ⟨⟨"delhi-police-act-1978", "122", "(a)(i)"⟩, ⟨"delhi-police-act-1978", "122", "(b)(ii)"⟩, "sub-clause (ii) of clause (b)"⟩,
  ⟨⟨"delhi-police-act-1978", "147", "(2)(a)"⟩, ⟨"delhi-police-act-1978", "5", "(b)"⟩, "clause (b) of section 5"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 11 := by decide +kernel

end IndiaLaw.Corpus.R.DelhiPoliceAct1978
