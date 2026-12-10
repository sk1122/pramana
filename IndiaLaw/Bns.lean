import IndiaLaw.Bns.Index
import IndiaLaw.Bns.Text.ChI
import IndiaLaw.Bns.Text.ChII
import IndiaLaw.Bns.Text.ChIII
import IndiaLaw.Bns.Text.ChIV
import IndiaLaw.Bns.Text.ChV
import IndiaLaw.Bns.Text.ChVI
import IndiaLaw.Bns.Text.ChVII
import IndiaLaw.Bns.Text.ChVIII
import IndiaLaw.Bns.Text.ChIX
import IndiaLaw.Bns.Text.ChX
import IndiaLaw.Bns.Text.ChXI
import IndiaLaw.Bns.Text.ChXII
import IndiaLaw.Bns.Text.ChXIII
import IndiaLaw.Bns.Text.ChXIV
import IndiaLaw.Bns.Text.ChXV
import IndiaLaw.Bns.Text.ChXVI
import IndiaLaw.Bns.Text.ChXVII
import IndiaLaw.Bns.Text.ChXVIII
import IndiaLaw.Bns.Text.ChXIX
import IndiaLaw.Bns.Text.ChXX
import IndiaLaw.Bns.Refs.ChI
import IndiaLaw.Bns.Refs.ChII
import IndiaLaw.Bns.Refs.ChIII
import IndiaLaw.Bns.Refs.ChIV
import IndiaLaw.Bns.Refs.ChV
import IndiaLaw.Bns.Refs.ChVI
import IndiaLaw.Bns.Refs.ChVII
import IndiaLaw.Bns.Refs.ChIX
import IndiaLaw.Bns.Refs.ChX
import IndiaLaw.Bns.Refs.ChXI
import IndiaLaw.Bns.Refs.ChXII
import IndiaLaw.Bns.Refs.ChXIII
import IndiaLaw.Bns.Refs.ChXIV
import IndiaLaw.Bns.Refs.ChXV
import IndiaLaw.Bns.Refs.ChXVII
import IndiaLaw.Bns.Refs.ChXVIII
import IndiaLaw.Bns.Refs.ChXIX
import IndiaLaw.Bns.Refs.ChXX

namespace IndiaLaw.Bns
open IndiaLaw

/-- Sections run 1 to 358 in order. -/
theorem numbered : index.numbered = true := by decide +kernel

theorem section_count : index.sections.length = 358 := by decide +kernel

/-- In every section the top-level sub-sections (or definitions) run (1), (2), ... with none skipped or repeated. -/
theorem subsections_unbroken : index.subsectionsUnbroken = true := by decide +kernel

end IndiaLaw.Bns
