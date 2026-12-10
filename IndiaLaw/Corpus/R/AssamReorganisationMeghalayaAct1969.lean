import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AssamReorganisationMeghalayaAct1969
import IndiaLaw.Corpus.A.PublicDebtAct1944
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.StatesReorganisationAct1956

namespace IndiaLaw.Corpus.R.AssamReorganisationMeghalayaAct1969
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AssamReorganisationMeghalayaAct1969.index, IndiaLaw.Corpus.A.PublicDebtAct1944.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"assam-reorganisation-meghalaya-act-1969", "23", "(2)(b)"⟩, ⟨"assam-reorganisation-meghalaya-act-1969", "23", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"assam-reorganisation-meghalaya-act-1969", "67", ""⟩, ⟨"assam-reorganisation-meghalaya-act-1969", "67", "(3)"⟩, "clause (3) thereof"⟩,
  ⟨⟨"assam-reorganisation-meghalaya-act-1969", "76", ""⟩, ⟨"states-reorganisation-act-1956", "16", ""⟩, "section 16 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"assam-reorganisation-meghalaya-act-1969", "82", "(2)(ii)"⟩, ⟨"assam-reorganisation-meghalaya-act-1969", "82", "(67)"⟩, "clause 67"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.AssamReorganisationMeghalayaAct1969
