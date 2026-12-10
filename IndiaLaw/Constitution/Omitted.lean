import IndiaLaw.Constitution.Index

/-! Articles in force that cite an omitted article. The theorems prove what the official text shows: the citing
    article is in force and the cited one is printed as omitted. Whether a citation is a fault is a reading
    (data/constitution/omitted-citations.tsv): "historical" (cites the article "as originally enacted"), "spent"
    (a transitional or commencement provision of 1949-56), "inoperative" (in a provision declared inoperative: article 370, C.O. 273), or "dangling" (live words that point at nothing). -/
namespace IndiaLaw.Constitution.Omitted
open IndiaLaw.Corpus IndiaLaw.Constitution

def citations : List Corpus.Ref := [
  ⟨⟨"coi", "312A", "(3)(b)"⟩, ⟨"coi", "314", ""⟩, "article 314"⟩,
  ⟨⟨"coi", "312A", "(4)"⟩, ⟨"coi", "314", ""⟩, "article 314"⟩,
  ⟨⟨"coi", "323B", "(2)(f)"⟩, ⟨"coi", "329A", ""⟩, "article 329A"⟩,
  ⟨⟨"coi", "370", "(1)(a)"⟩, ⟨"coi", "238", ""⟩, "article 238"⟩,
  ⟨⟨"coi", "372", "(3)/expl4"⟩, ⟨"coi", "382", "(1)"⟩, "clause (1) of article 382"⟩,
  ⟨⟨"coi", "392", "(3)"⟩, ⟨"coi", "391", ""⟩, "article 391"⟩,
  ⟨⟨"coi", "394", ""⟩, ⟨"coi", "379", ""⟩, "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393"⟩,
  ⟨⟨"coi", "394", ""⟩, ⟨"coi", "380", ""⟩, "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393"⟩,
  ⟨⟨"coi", "394", ""⟩, ⟨"coi", "388", ""⟩, "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393"⟩,
  ⟨⟨"coi", "394", ""⟩, ⟨"coi", "391", ""⟩, "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393"⟩]

theorem cite_omitted_articles :
    citations.all (fun r => omitted.contains r.dst.sec && !r.resolves ix && (r.src.act != "coi" || articles.has r.src.sec)) = true := by
  decide +kernel

/-- Read as dangling: live words citing an article that no longer exists. -/
def dangling : List Corpus.Ref := [
  ⟨⟨"coi", "323B", "(2)(f)"⟩, ⟨"coi", "329A", ""⟩, "article 329A"⟩]

theorem dangling_are_citations : dangling.all (fun r => citations.any (fun c => c.src == r.src && c.dst == r.dst)) = true := by
  decide +kernel

/-- References whose list or range runs over omitted articles ("articles 268 to 279" spans 268A, 272, 278): the
    range is read as covering only the articles that exist; these are not citations. -/
def rangeGaps : List (String × String) := [("354", "268A"), ("354", "272"), ("354", "278")]

theorem range_gaps_omitted : rangeGaps.all (fun p => omitted.contains p.2) = true := by decide

end IndiaLaw.Constitution.Omitted
