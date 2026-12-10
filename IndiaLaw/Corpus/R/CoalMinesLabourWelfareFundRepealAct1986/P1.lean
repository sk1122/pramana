import IndiaLaw.Corpus.R.CoalMinesLabourWelfareFundRepealAct1986

namespace IndiaLaw.Corpus.R.CoalMinesLabourWelfareFundRepealAct1986
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"coal-mines-labour-welfare-fund-repeal-act-1986", "5", ""⟩, ⟨"coal-mines-labour-welfare-fund-repeal-act-1986", "4", ""⟩, "section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CoalMinesLabourWelfareFundRepealAct1986
