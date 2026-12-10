import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DeliveryOfBooksAndNewspapersPublicLibrariesAct1954
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(aa)", "(b)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)"]),
    ("3A", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("5A", [""]),
    ("5B", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)"])]


/-- Delivery of Books and Newspapers Public Libraries Act, 1954: every section's subdivision paths. Source: India Code the-delivery-of-books-and-newspapers-public-libraries-act-1954. -/
def index : ActIndex := {
  id := "delivery-of-books-and-newspapers-public-libraries-act-1954", title := "Delivery of Books and Newspapers Public Libraries Act, 1954",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DeliveryOfBooksAndNewspapersPublicLibrariesAct1954
