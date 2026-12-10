import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.LegalServicesAuthoritiesAct1987

namespace IndiaLaw.Corpus.R.LegalServicesAuthoritiesAct1987
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.LegalServicesAuthoritiesAct1987.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"legal-services-authorities-act-1987", "19", "(3)"⟩, ⟨"legal-services-authorities-act-1987", "19", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "19", "(4)"⟩, ⟨"legal-services-authorities-act-1987", "19", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "20", "(1)"⟩, ⟨"legal-services-authorities-act-1987", "20", "(i)(b)"⟩, "sub-clause (b) of clause (i)"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "20", "(1)"⟩, ⟨"legal-services-authorities-act-1987", "20", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "20", "(2)"⟩, ⟨"legal-services-authorities-act-1987", "19", "(5)(ii)"⟩, "clause (ii) of sub-section (5) of section 19"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "22B", "(2)(a)"⟩, ⟨"legal-services-authorities-act-1987", "22B", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "27", "(2)(a)"⟩, ⟨"legal-services-authorities-act-1987", "3", "(2)(c)"⟩, "clause (c) of sub-section (2) of section3"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "27", "(2)(f)"⟩, ⟨"legal-services-authorities-act-1987", "3A", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 3A"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "27", "(2)(i)"⟩, ⟨"legal-services-authorities-act-1987", "12", "(h)"⟩, "clause (h) of section12"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "27", "(2)(l)"⟩, ⟨"legal-services-authorities-act-1987", "22", "(1)(e)"⟩, "clause (e) of sub-section (1) of section22"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "28", "(2)(a)"⟩, ⟨"legal-services-authorities-act-1987", "6", "(2)(c)"⟩, "clause (c) of sub-section (2) of section6"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "28", "(2)(h)"⟩, ⟨"legal-services-authorities-act-1987", "9", "(2)(b)"⟩, "clause (b) of sub-section (2) of section9"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "28", "(2)(k)"⟩, ⟨"legal-services-authorities-act-1987", "11A", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 11A"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "28", "(2)(n)"⟩, ⟨"legal-services-authorities-act-1987", "12", "(h)"⟩, "clause (h) of section12"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "29A", "(2)(a)"⟩, ⟨"legal-services-authorities-act-1987", "7", "(2)(d)"⟩, "clause (d) of sub-section (2) of section7"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "29A", "(2)(c)"⟩, ⟨"legal-services-authorities-act-1987", "8A", "(2)(b)"⟩, "clause (b) of sub-section (2) of section8A"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "29A", "(2)(f)"⟩, ⟨"legal-services-authorities-act-1987", "8A", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 8A"⟩,
  ⟨⟨"legal-services-authorities-act-1987", "29A", "(2)(g)"⟩, ⟨"legal-services-authorities-act-1987", "10", "(2)(c)"⟩, "clause (c) of sub-section (2) of section10"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.LegalServicesAuthoritiesAct1987
