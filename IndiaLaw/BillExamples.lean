import IndiaLaw.Charter

/-! Bills written in the language of `IndiaLaw.Lang`, each checked by the kernel against the tests. -/
namespace IndiaLaw.BillExamples
open IndiaLaw.Lang

bill Sixteen "Votes at sixteen" where
  in a326 replace "eighteen years" with "sixteen years"

bill BiggerHouse "A Lok Sabha of 600 from the States" where
  in a81 replace "not more than five hundred and thirty members chosen by direct election from territorial constituencies in the States" with "not more than six hundred members chosen by direct election from territorial constituencies in the States"

#test Sixteen
#test BiggerHouse
breaks Sixteen ["vote_at_eighteen"]
breaks BiggerHouse ["ls_states"]

end IndiaLaw.BillExamples
