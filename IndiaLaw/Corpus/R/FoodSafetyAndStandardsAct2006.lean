import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.Bnss
import IndiaLaw.Corpus.A.DrugsAndCosmeticsAct1940
import IndiaLaw.Corpus.A.FoodSafetyAndStandardsAct2006
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.FoodSafetyAndStandardsAct2006
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.Bnss.index, IndiaLaw.Corpus.A.DrugsAndCosmeticsAct1940.index, IndiaLaw.Corpus.A.FoodSafetyAndStandardsAct2006.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"food-safety-and-standards-act-2006", "71", "(3)"⟩, ⟨"bns", "229", ""⟩, "sections 229 and 267"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "71", "(3)"⟩, ⟨"bns", "267", ""⟩, "sections 229 and 267"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "91", "(2)(h)"⟩, ⟨"food-safety-and-standards-act-2006", "47", "(4)"⟩, "sub-section (4)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"food-safety-and-standards-act-2006", "6", "(1)(a)"⟩, ⟨"food-safety-and-standards-act-2006", "6", "(e)"⟩, "clause (e)"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "8", "(2)"⟩, ⟨"food-safety-and-standards-act-2006", "8", "(1)(d)"⟩, "clauses (d) and (e) of sub-section (1)"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "8", "(2)"⟩, ⟨"food-safety-and-standards-act-2006", "8", "(1)(e)"⟩, "clauses (d) and (e) of sub-section (1)"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "22", "(1)(b)(ii)"⟩, ⟨"drugs-and-cosmetics-act-1940", "3", "(a)"⟩, "clauses (a) and (h) of section 3 of the Drugs and Cosmetics Act, 1940"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "22", "(1)(b)(ii)"⟩, ⟨"drugs-and-cosmetics-act-1940", "3", "(h)"⟩, "clauses (a) and (h) of section 3 of the Drugs and Cosmetics Act, 1940"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "38", "(4)"⟩, ⟨"food-safety-and-standards-act-2006", "38", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "47", "(1)(c)(ii)"⟩, ⟨"food-safety-and-standards-act-2006", "47", "(iii)"⟩, "sub-clauses (i) and (iii)"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "78", ""⟩, ⟨"bnss", "385", "(3)"⟩, "sub-section (3) of section 385 of the Bharatiya Nagarik Suraksha Sanhita, 2023"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "80", "(4)"⟩, ⟨"food-safety-and-standards-act-2006", "80", "(2)(b)"⟩, "sub-clause (b) of clause (2)"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "91", "(2)(g)"⟩, ⟨"food-safety-and-standards-act-2006", "68", "(1)"⟩, "sub-section (1) of section 68"⟩,
  ⟨⟨"food-safety-and-standards-act-2006", "99", "(2)"⟩, ⟨"food-safety-and-standards-act-2006", "99", "(1)"⟩, "sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.FoodSafetyAndStandardsAct2006
