import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.IndianStampAct1899
import IndiaLaw.Corpus.A.RegistrationAct1908
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.RegistrationAct1908
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.IndianStampAct1899.index, IndiaLaw.Corpus.A.RegistrationAct1908.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"registration-act-1908", "17", "(3)(i)"⟩, ⟨"registration-act-1908", "17", "(1)(e)"⟩, "clause (e)"⟩,
  ⟨⟨"registration-act-1908", "17", "(3)(g)(ii)"⟩, ⟨"registration-act-1908", "17", "(1)(e)"⟩, "clause (e)"⟩,
  ⟨⟨"registration-act-1908", "17", "(3)(g)"⟩, ⟨"registration-act-1908", "17", "(1)(e)"⟩, "clause (e)"⟩,
  ⟨⟨"registration-act-1908", "28", ""⟩, ⟨"registration-act-1908", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"registration-act-1908", "28", ""⟩, ⟨"registration-act-1908", "28", "(i)(a)"⟩, "clauses (a), (b), (c) , (d) and (e)"⟩,
  ⟨⟨"registration-act-1908", "28", ""⟩, ⟨"registration-act-1908", "17", "(1)(b)"⟩, "clauses (a), (b), (c) , (d) and (e)"⟩,
  ⟨⟨"registration-act-1908", "28", ""⟩, ⟨"registration-act-1908", "17", "(1)(c)"⟩, "clauses (a), (b), (c) , (d) and (e)"⟩,
  ⟨⟨"registration-act-1908", "28", ""⟩, ⟨"registration-act-1908", "17", "(1)(e)"⟩, "clauses (a), (b), (c) , (d) and (e)"⟩,
  ⟨⟨"registration-act-1908", "28", ""⟩, ⟨"registration-act-1908", "17", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"registration-act-1908", "28", ""⟩, ⟨"registration-act-1908", "18", "(b)"⟩, "clauses (a), (b)"⟩,
  ⟨⟨"registration-act-1908", "32A", "(ii)(ii)"⟩, ⟨"registration-act-1908", "32A", "(2)(c)"⟩, "clauses (b) and (c)"⟩,
  ⟨⟨"registration-act-1908", "32A", "(6)"⟩, ⟨"registration-act-1908", "32A", "(2)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"registration-act-1908", "32A", "(6)(ii)"⟩, ⟨"registration-act-1908", "32A", "(2)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"registration-act-1908", "52", "(2)"⟩, ⟨"registration-act-1908", "52", "(1)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"registration-act-1908", "52", "(2)(ii)"⟩, ⟨"registration-act-1908", "52", "(1)(b)"⟩, "clauses (b) and (c)"⟩,
  ⟨⟨"registration-act-1908", "69", "(2)"⟩, ⟨"registration-act-1908", "69", "(1)(g)"⟩, "clause (g)"⟩,
  ⟨⟨"registration-act-1908", "69", "(2)"⟩, ⟨"registration-act-1908", "69", "(1)(i)"⟩, "clause (i)"⟩,
  ⟨⟨"registration-act-1908", "69", "(2)"⟩, ⟨"registration-act-1908", "69", "(1)(h)"⟩, "clause (h)"⟩,
  ⟨⟨"registration-act-1908", "69", "(2)(hhhh)"⟩, ⟨"registration-act-1908", "69", "(1)(d)"⟩, "clause (d)"⟩,
  ⟨⟨"registration-act-1908", "89", "(4)(y)(viii)"⟩, ⟨"registration-act-1908", "89", "(2)(a)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"registration-act-1908", "89", "(4)(y)(viii)"⟩, ⟨"registration-act-1908", "89", "(2)(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"registration-act-1908", "91", "(1)"⟩, ⟨"registration-act-1908", "91", "(2)(a)"⟩, "clauses (a), (b), (c)"⟩,
  ⟨⟨"registration-act-1908", "91", "(1)"⟩, ⟨"registration-act-1908", "91", "(2)(b)"⟩, "clauses (a), (b), (c)"⟩,
  ⟨⟨"registration-act-1908", "91", "(1)"⟩, ⟨"registration-act-1908", "91", "(2)(c)"⟩, "clauses (a), (b), (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"registration-act-1908", "17", "(3)(b)(ii)"⟩, ⟨"registration-act-1908", "17", "(xii)"⟩, "clause (xii)"⟩,
  ⟨⟨"registration-act-1908", "28", ""⟩, ⟨"registration-act-1908", "28", "(d)"⟩, "clauses (a), (b), (c) , (d) and (e)"⟩,
  ⟨⟨"registration-act-1908", "50", "(1)"⟩, ⟨"registration-act-1908", "17", "(b)"⟩, "clauses (a), (b), (c) and (d) of section 17"⟩,
  ⟨⟨"registration-act-1908", "50", "(1)"⟩, ⟨"registration-act-1908", "17", "(d)"⟩, "clauses (a), (b), (c) and (d) of section 17"⟩,
  ⟨⟨"registration-act-1908", "51", "(3)"⟩, ⟨"registration-act-1908", "18", "(f)"⟩, "clauses (d) and (f) of section 18"⟩,
  ⟨⟨"registration-act-1908", "80B", ""⟩, ⟨"registration-act-1908", "80A", ""⟩, "section 80A"⟩,
  ⟨⟨"registration-act-1908", "80B", "(1)"⟩, ⟨"indian-stamp-act-1899", "47A", ""⟩, "section 47A of the Indian Stamp Act, 1899"⟩,
  ⟨⟨"registration-act-1908", "80B", "(2)"⟩, ⟨"indian-stamp-act-1899", "47A", ""⟩, "section 47A of the Indian Stamp Act, 1899"⟩,
  ⟨⟨"registration-act-1908", "80B", "(2)"⟩, ⟨"registration-act-1908", "80A", ""⟩, "section 80A"⟩,
  ⟨⟨"registration-act-1908", "80B", "(3)"⟩, ⟨"registration-act-1908", "80A", ""⟩, "sub-section (2) of section 80A"⟩,
  ⟨⟨"registration-act-1908", "80E", ""⟩, ⟨"registration-act-1908", "82A", ""⟩, "section 82A"⟩,
  ⟨⟨"registration-act-1908", "83", "(2)"⟩, ⟨"registration-act-1908", "71", "(3)"⟩, "sub-section (3) of section 71"⟩,
  ⟨⟨"registration-act-1908", "83B", ""⟩, ⟨"registration-act-1908", "83A", ""⟩, "section 83A"⟩,
  ⟨⟨"registration-act-1908", "89", "(2)(l)"⟩, ⟨"transfer-of-property-act-1882", "58", "(f)"⟩, "clause (f) of section 58 of the Transfer of Property Act, 1882"⟩,
  ⟨⟨"registration-act-1908", "89C", ""⟩, ⟨"registration-act-1908", "89B", ""⟩, "section 89B"⟩,
  ⟨⟨"registration-act-1908", "89D", "(1)"⟩, ⟨"registration-act-1908", "89A", ""⟩, "section 89A and section 8"⟩,
  ⟨⟨"registration-act-1908", "91", "(1)"⟩, ⟨"registration-act-1908", "91", "(d)"⟩, "clause (d)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 9 := by decide +kernel

end IndiaLaw.Corpus.R.RegistrationAct1908
