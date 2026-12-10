import IndiaLaw.Corpus.R.DeliveryOfBooksAndNewspapersPublicLibrariesAct1954

namespace IndiaLaw.Corpus.R.DeliveryOfBooksAndNewspapersPublicLibrariesAct1954
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"delivery-of-books-and-newspapers-public-libraries-act-1954", "3", "(4)"⟩, ⟨"delivery-of-books-and-newspapers-public-libraries-act-1954", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delivery-of-books-and-newspapers-public-libraries-act-1954", "4", ""⟩, ⟨"delivery-of-books-and-newspapers-public-libraries-act-1954", "3", ""⟩, "section 3"⟩,
  ⟨⟨"delivery-of-books-and-newspapers-public-libraries-act-1954", "5A", ""⟩, ⟨"delivery-of-books-and-newspapers-public-libraries-act-1954", "5", ""⟩, "section 5"⟩,
  ⟨⟨"delivery-of-books-and-newspapers-public-libraries-act-1954", "5B", "(1)"⟩, ⟨"delivery-of-books-and-newspapers-public-libraries-act-1954", "5A", ""⟩, "section 5A"⟩,
  ⟨⟨"delivery-of-books-and-newspapers-public-libraries-act-1954", "5B", "(4)"⟩, ⟨"delivery-of-books-and-newspapers-public-libraries-act-1954", "5B", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DeliveryOfBooksAndNewspapersPublicLibrariesAct1954
