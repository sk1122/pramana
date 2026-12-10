import IndiaLaw.Corpus.R.SportsBroadcastingSignalsMandatorySharingWithPrasarbharatiAct2007

namespace IndiaLaw.Corpus.R.SportsBroadcastingSignalsMandatorySharingWithPrasarbharatiAct2007
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "2", "(1)(k)"⟩, ⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "5", ""⟩, "section 5"⟩,
  ⟨⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "2", "(1)(r)"⟩, ⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "5", ""⟩, "section 5"⟩,
  ⟨⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "3", "(2)"⟩, ⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "3", "(3)"⟩, ⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "4", ""⟩, ⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "3", ""⟩, "section 3"⟩,
  ⟨⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "6", "(2)"⟩, ⟨"sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", "6", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SportsBroadcastingSignalsMandatorySharingWithPrasarbharatiAct2007
