import IndiaLaw.Corpus.R.LalitKalaAkadamiTakingOverOfManagementAct1997

namespace IndiaLaw.Corpus.R.LalitKalaAkadamiTakingOverOfManagementAct1997
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "2", "(a)"⟩, ⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "4", ""⟩, "section 4"⟩,
  ⟨⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "5", ""⟩, ⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "3", "(3)"⟩, "sub-section (3) of section 3"⟩,
  ⟨⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "5", ""⟩, ⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "3", "(4)"⟩, "sub-section (4) of that section"⟩,
  ⟨⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "6", "(1)"⟩, ⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "6", "(2)"⟩, ⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "7", "(1)"⟩, ⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "6", "(2)"⟩, "sub-section (2) of section 6"⟩,
  ⟨⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "7", "(2)"⟩, ⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "13", "(2)"⟩, ⟨"lalit-kala-akadami-taking-over-of-management-act-1997", "13", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.LalitKalaAkadamiTakingOverOfManagementAct1997
