import IndiaLaw.Constitution.Index

/-! References inside the Constitution that resolve only under a looser reading of the words. Each reading is in
    build/constitution-lean.json (`how`): mostly "clause (a)" used for a sibling sub-clause, as in article 55(2)(c),
    "clauses (a) and (b)", meaning 55(2)(a) and (b). -/
namespace IndiaLaw.Constitution.Loose
open IndiaLaw.Corpus IndiaLaw.Constitution

def loose : List Corpus.Ref := [
  ⟨⟨"coi", "35", "(a)(ii)"⟩, ⟨"coi", "35", "(a)(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"coi-sch", "6", "4(5)(iii)(b)"⟩, ⟨"coi-sch", "6", "4(4)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"coi-sch", "6", "4(5)(iii)(c)"⟩, ⟨"coi-sch", "6", "4(4)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"coi-sch", "6", "4(5)(iii)(a)#2"⟩, ⟨"coi-sch", "6", "4(4)(e)"⟩, "clause (e)"⟩]

theorem loose_resolve : loose.all (Corpus.Ref.resolves ix) = true := by decide +kernel

/-- As written ("clause (a)" taken as a clause of the article itself), none of them resolves. -/
def asWritten : List Corpus.Ref := [
  ⟨⟨"coi", "35", "(a)(ii)"⟩, ⟨"coi", "35", "(ii)"⟩, "sub-clause (ii)"⟩]

theorem as_written_unresolved : asWritten.all (fun r => !r.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Loose
