import IndiaLaw.Corpus.R.VictoriaMemorialAct1903

namespace IndiaLaw.Corpus.R.VictoriaMemorialAct1903
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"victoria-memorial-act-1903", "2", "(3A)"⟩, ⟨"victoria-memorial-act-1903", "2", "(1)(b)"⟩, "clauses (b), (d), (e), (f), (g) and (h) of sub-section (1)"⟩,
  ⟨⟨"victoria-memorial-act-1903", "2", "(3A)"⟩, ⟨"victoria-memorial-act-1903", "2", "(1)(d)"⟩, "clauses (b), (d), (e), (f), (g) and (h) of sub-section (1)"⟩,
  ⟨⟨"victoria-memorial-act-1903", "2", "(3A)"⟩, ⟨"victoria-memorial-act-1903", "2", "(1)(e)"⟩, "clauses (b), (d), (e), (f), (g) and (h) of sub-section (1)"⟩,
  ⟨⟨"victoria-memorial-act-1903", "2", "(3A)"⟩, ⟨"victoria-memorial-act-1903", "2", "(1)(f)"⟩, "clauses (b), (d), (e), (f), (g) and (h) of sub-section (1)"⟩,
  ⟨⟨"victoria-memorial-act-1903", "2", "(3A)"⟩, ⟨"victoria-memorial-act-1903", "2", "(1)(g)"⟩, "clauses (b), (d), (e), (f), (g) and (h) of sub-section (1)"⟩,
  ⟨⟨"victoria-memorial-act-1903", "2", "(3A)"⟩, ⟨"victoria-memorial-act-1903", "2", "(1)(h)"⟩, "clauses (b), (d), (e), (f), (g) and (h) of sub-section (1)"⟩,
  ⟨⟨"victoria-memorial-act-1903", "2", "(5)"⟩, ⟨"victoria-memorial-act-1903", "2", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.VictoriaMemorialAct1903
