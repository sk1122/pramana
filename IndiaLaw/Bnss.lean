import IndiaLaw.Bnss.Index
import IndiaLaw.Bnss.Text.ChI
import IndiaLaw.Bnss.Text.ChII
import IndiaLaw.Bnss.Text.ChIII
import IndiaLaw.Bnss.Text.ChIV
import IndiaLaw.Bnss.Text.ChV
import IndiaLaw.Bnss.Text.ChVI
import IndiaLaw.Bnss.Text.ChVII
import IndiaLaw.Bnss.Text.ChVIII
import IndiaLaw.Bnss.Text.ChIX
import IndiaLaw.Bnss.Text.ChX
import IndiaLaw.Bnss.Text.ChXI
import IndiaLaw.Bnss.Text.ChXII
import IndiaLaw.Bnss.Text.ChXIII
import IndiaLaw.Bnss.Text.ChXIV
import IndiaLaw.Bnss.Text.ChXV
import IndiaLaw.Bnss.Text.ChXVI
import IndiaLaw.Bnss.Text.ChXVII
import IndiaLaw.Bnss.Text.ChXVIII
import IndiaLaw.Bnss.Text.ChXIX
import IndiaLaw.Bnss.Text.ChXX
import IndiaLaw.Bnss.Text.ChXXI
import IndiaLaw.Bnss.Text.ChXXII
import IndiaLaw.Bnss.Text.ChXXIII
import IndiaLaw.Bnss.Text.ChXXIV
import IndiaLaw.Bnss.Text.ChXXV
import IndiaLaw.Bnss.Text.ChXXVI
import IndiaLaw.Bnss.Text.ChXXVII
import IndiaLaw.Bnss.Text.ChXXVIII
import IndiaLaw.Bnss.Text.ChXXIX
import IndiaLaw.Bnss.Text.ChXXX
import IndiaLaw.Bnss.Text.ChXXXI
import IndiaLaw.Bnss.Text.ChXXXII
import IndiaLaw.Bnss.Text.ChXXXIII
import IndiaLaw.Bnss.Text.ChXXXIV
import IndiaLaw.Bnss.Text.ChXXXV
import IndiaLaw.Bnss.Text.ChXXXVI
import IndiaLaw.Bnss.Text.ChXXXVII
import IndiaLaw.Bnss.Text.ChXXXVIII
import IndiaLaw.Bnss.Text.ChXXXIX
import IndiaLaw.Bnss.Refs.ChI
import IndiaLaw.Bnss.Refs.ChII
import IndiaLaw.Bnss.Refs.ChIII
import IndiaLaw.Bnss.Refs.ChIV
import IndiaLaw.Bnss.Refs.ChV
import IndiaLaw.Bnss.Refs.ChVI
import IndiaLaw.Bnss.Refs.ChVII
import IndiaLaw.Bnss.Refs.ChVIII
import IndiaLaw.Bnss.Refs.ChIX
import IndiaLaw.Bnss.Refs.ChX
import IndiaLaw.Bnss.Refs.ChXI
import IndiaLaw.Bnss.Refs.ChXII
import IndiaLaw.Bnss.Refs.ChXIII
import IndiaLaw.Bnss.Refs.ChXIV
import IndiaLaw.Bnss.Refs.ChXV
import IndiaLaw.Bnss.Refs.ChXVI
import IndiaLaw.Bnss.Refs.ChXVII
import IndiaLaw.Bnss.Refs.ChXVIII
import IndiaLaw.Bnss.Refs.ChXIX
import IndiaLaw.Bnss.Refs.ChXX
import IndiaLaw.Bnss.Refs.ChXXI
import IndiaLaw.Bnss.Refs.ChXXII
import IndiaLaw.Bnss.Refs.ChXXIII
import IndiaLaw.Bnss.Refs.ChXXIV
import IndiaLaw.Bnss.Refs.ChXXV
import IndiaLaw.Bnss.Refs.ChXXVI
import IndiaLaw.Bnss.Refs.ChXXVII
import IndiaLaw.Bnss.Refs.ChXXVIII
import IndiaLaw.Bnss.Refs.ChXXIX
import IndiaLaw.Bnss.Refs.ChXXX
import IndiaLaw.Bnss.Refs.ChXXXI
import IndiaLaw.Bnss.Refs.ChXXXII
import IndiaLaw.Bnss.Refs.ChXXXIII
import IndiaLaw.Bnss.Refs.ChXXXIV
import IndiaLaw.Bnss.Refs.ChXXXV
import IndiaLaw.Bnss.Refs.ChXXXVI
import IndiaLaw.Bnss.Refs.ChXXXVII
import IndiaLaw.Bnss.Refs.ChXXXVIII
import IndiaLaw.Bnss.Refs.ChXXXIX

namespace IndiaLaw.Bnss
open IndiaLaw

/-- Sections run 1 to 531 in order. -/
theorem numbered : index.numbered = true := by decide +kernel

theorem section_count : index.sections.length = 531 := by decide +kernel

/-- In every section the top-level sub-sections (or definitions) run (1), (2), ... with none skipped or repeated. -/
theorem subsections_unbroken : index.subsectionsUnbroken = true := by decide +kernel

end IndiaLaw.Bnss
