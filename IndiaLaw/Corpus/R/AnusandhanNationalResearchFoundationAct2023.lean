import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AnusandhanNationalResearchFoundationAct2023
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.AnusandhanNationalResearchFoundationAct2023
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AnusandhanNationalResearchFoundationAct2023.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"anusandhan-national-research-foundation-act-2023", "5", "(4)"⟩, ⟨"anusandhan-national-research-foundation-act-2023", "5", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"anusandhan-national-research-foundation-act-2023", "7", "(4)"⟩, ⟨"anusandhan-national-research-foundation-act-2023", "7", "(3)(b)"⟩, "clause (b) of sub-section (3)"⟩,
  ⟨⟨"anusandhan-national-research-foundation-act-2023", "13", "(2)"⟩, ⟨"anusandhan-national-research-foundation-act-2023", "13", "(1)(f)"⟩, "clauses (a), (b), (c), (d) and (f) of sub-section (1)"⟩,
  ⟨⟨"anusandhan-national-research-foundation-act-2023", "23", "(2)(e)"⟩, ⟨"anusandhan-national-research-foundation-act-2023", "13", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 13"⟩,
  ⟨⟨"anusandhan-national-research-foundation-act-2023", "23", "(2)(k)"⟩, ⟨"anusandhan-national-research-foundation-act-2023", "27", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 27"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AnusandhanNationalResearchFoundationAct2023
