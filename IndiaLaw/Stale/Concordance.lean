import IndiaLaw.Index

/-!
# Concordance: repealed codes to the codes of 2023

Rows marked `reading` were checked by reading both texts (data/concordance/checked.tsv). Rows marked `text-match`
are the clear winners of a TF-IDF comparison of the old section with every section and subdivision of the new code
(tools/concord.py): score at least 0.6 and at least 0.2 ahead of any other section. Old texts: India Code
consolidations of the three codes, with the IPC's 2013-2018 sections from an unofficial 2021 consolidation.
-/

namespace IndiaLaw.Stale
open IndiaLaw

def concordance : List Concord := [
  -- crpc 100: text-match 0.985
  ⟨{ code := "crpc", sec := "100", path := "" }, .at { act := "bnss", sec := 103, path := "" }⟩,
  -- crpc 102: text-match 1.0
  ⟨{ code := "crpc", sec := "102", path := "" }, .at { act := "bnss", sec := 106, path := "" }⟩,
  -- crpc 107: text-match 0.975
  ⟨{ code := "crpc", sec := "107", path := "" }, .at { act := "bnss", sec := 126, path := "" }⟩,
  -- crpc 108: text-match 0.875
  ⟨{ code := "crpc", sec := "108", path := "" }, .at { act := "bnss", sec := 127, path := "" }⟩,
  -- crpc 109: text-match 0.955
  ⟨{ code := "crpc", sec := "109", path := "" }, .at { act := "bnss", sec := 128, path := "" }⟩,
  -- crpc 110: text-match 0.868
  ⟨{ code := "crpc", sec := "110", path := "" }, .at { act := "bnss", sec := 129, path := "" }⟩,
  -- crpc 117: text-match 0.916
  ⟨{ code := "crpc", sec := "117", path := "" }, .at { act := "bnss", sec := 136, path := "" }⟩,
  -- crpc 119: text-match 1.0
  ⟨{ code := "crpc", sec := "119", path := "" }, .at { act := "bnss", sec := 138, path := "" }⟩,
  -- crpc 120: text-match 0.968
  ⟨{ code := "crpc", sec := "120", path := "" }, .at { act := "bnss", sec := 139, path := "" }⟩,
  -- crpc 121: text-match 0.977
  ⟨{ code := "crpc", sec := "121", path := "" }, .at { act := "bnss", sec := 140, path := "" }⟩,
  -- crpc 122: text-match 0.965
  ⟨{ code := "crpc", sec := "122", path := "" }, .at { act := "bnss", sec := 141, path := "" }⟩,
  -- crpc 123: text-match 0.99
  ⟨{ code := "crpc", sec := "123", path := "" }, .at { act := "bnss", sec := 142, path := "" }⟩,
  -- crpc 124: text-match 0.902
  ⟨{ code := "crpc", sec := "124", path := "" }, .at { act := "bnss", sec := 143, path := "" }⟩,
  -- crpc 125: text-match 0.765
  ⟨{ code := "crpc", sec := "125", path := "" }, .at { act := "bnss", sec := 144, path := "" }⟩,
  -- crpc 126: text-match 0.953
  ⟨{ code := "crpc", sec := "126", path := "" }, .at { act := "bnss", sec := 145, path := "" }⟩,
  -- crpc 127: text-match 0.819
  ⟨{ code := "crpc", sec := "127", path := "" }, .at { act := "bnss", sec := 146, path := "" }⟩,
  -- crpc 128: text-match 0.945
  ⟨{ code := "crpc", sec := "128", path := "" }, .at { act := "bnss", sec := 147, path := "" }⟩,
  -- crpc 144: text-match 0.96
  ⟨{ code := "crpc", sec := "144", path := "" }, .at { act := "bnss", sec := 163, path := "" }⟩,
  -- crpc 145: text-match 0.976
  ⟨{ code := "crpc", sec := "145", path := "" }, .at { act := "bnss", sec := 164, path := "" }⟩,
  -- crpc 146: text-match 1.0
  ⟨{ code := "crpc", sec := "146", path := "" }, .at { act := "bnss", sec := 165, path := "" }⟩,
  -- crpc 147: text-match 0.971
  ⟨{ code := "crpc", sec := "147", path := "" }, .at { act := "bnss", sec := 166, path := "" }⟩,
  -- crpc 148: text-match 0.932
  ⟨{ code := "crpc", sec := "148", path := "" }, .at { act := "bnss", sec := 167, path := "" }⟩,
  -- crpc 153: reading; none; inspection of weights and measures by the police: no such power in the BNSS (the word "weights" does not occur in it)
  ⟨{ code := "crpc", sec := "153", path := "" }, .dropped⟩,
  -- crpc 16: reading; none; Courts of Metropolitan Magistrates: abolished; the BNSS has no Metropolitan Magistrates
  ⟨{ code := "crpc", sec := "16", path := "" }, .dropped⟩,
  -- crpc 164: text-match 0.756
  ⟨{ code := "crpc", sec := "164", path := "" }, .at { act := "bnss", sec := 183, path := "" }⟩,
  -- crpc 164A: text-match 0.91
  ⟨{ code := "crpc", sec := "164A", path := "" }, .at { act := "bnss", sec := 184, path := "" }⟩,
  -- crpc 167: text-match 0.623
  ⟨{ code := "crpc", sec := "167", path := "" }, .at { act := "bnss", sec := 187, path := "" }⟩,
  -- crpc 173: text-match 0.778
  ⟨{ code := "crpc", sec := "173", path := "" }, .at { act := "bnss", sec := 193, path := "" }⟩,
  -- crpc 176: text-match 0.911
  ⟨{ code := "crpc", sec := "176", path := "" }, .at { act := "bnss", sec := 196, path := "" }⟩,
  -- crpc 188: text-match 0.956
  ⟨{ code := "crpc", sec := "188", path := "" }, .at { act := "bnss", sec := 208, path := "" }⟩,
  -- crpc 195: text-match 0.894
  ⟨{ code := "crpc", sec := "195", path := "" }, .at { act := "bnss", sec := 215, path := "" }⟩,
  -- crpc 197: text-match 0.647
  ⟨{ code := "crpc", sec := "197", path := "" }, .at { act := "bnss", sec := 218, path := "" }⟩,
  -- crpc 2: text-match 0.731
  ⟨{ code := "crpc", sec := "2", path := "" }, .at { act := "bnss", sec := 2, path := "" }⟩,
  -- crpc 2(e): reading; High Court
  ⟨{ code := "crpc", sec := "2", path := "(e)" }, .at { act := "bnss", sec := 2, path := "(1)(j)" }⟩,
  -- crpc 2(k): reading; none; metropolitan area: the BNSS has no metropolitan areas (the word "Metropolitan" does not occur in it)
  ⟨{ code := "crpc", sec := "2", path := "(k)" }, .dropped⟩,
  -- crpc 2(u): reading; Public Prosecutor
  ⟨{ code := "crpc", sec := "2", path := "(u)" }, .at { act := "bnss", sec := 2, path := "(1)(v)" }⟩,
  -- crpc 203: text-match 0.872
  ⟨{ code := "crpc", sec := "203", path := "" }, .at { act := "bnss", sec := 226, path := "" }⟩,
  -- crpc 204: text-match 0.904
  ⟨{ code := "crpc", sec := "204", path := "" }, .at { act := "bnss", sec := 227, path := "" }⟩,
  -- crpc 223: text-match 0.937
  ⟨{ code := "crpc", sec := "223", path := "" }, .at { act := "bnss", sec := 246, path := "" }⟩,
  -- crpc 25: text-match 0.679
  ⟨{ code := "crpc", sec := "25", path := "" }, .at { act := "bnss", sec := 19, path := "" }⟩,
  -- crpc 250: text-match 0.961
  ⟨{ code := "crpc", sec := "250", path := "" }, .at { act := "bnss", sec := 273, path := "" }⟩,
  -- crpc 260: text-match 0.605
  ⟨{ code := "crpc", sec := "260", path := "" }, .at { act := "bnss", sec := 283, path := "" }⟩,
  -- crpc 262: text-match 0.913
  ⟨{ code := "crpc", sec := "262", path := "" }, .at { act := "bnss", sec := 285, path := "" }⟩,
  -- crpc 263: text-match 0.979
  ⟨{ code := "crpc", sec := "263", path := "" }, .at { act := "bnss", sec := 286, path := "" }⟩,
  -- crpc 264: text-match 1.0
  ⟨{ code := "crpc", sec := "264", path := "" }, .at { act := "bnss", sec := 287, path := "" }⟩,
  -- crpc 265: text-match 0.915
  ⟨{ code := "crpc", sec := "265", path := "" }, .at { act := "bnss", sec := 288, path := "" }⟩,
  -- crpc 265B: text-match 0.929
  ⟨{ code := "crpc", sec := "265B", path := "" }, .at { act := "bnss", sec := 290, path := "" }⟩,
  -- crpc 265C: text-match 0.951
  ⟨{ code := "crpc", sec := "265C", path := "" }, .at { act := "bnss", sec := 291, path := "" }⟩,
  -- crpc 284: text-match 0.95
  ⟨{ code := "crpc", sec := "284", path := "" }, .at { act := "bnss", sec := 319, path := "" }⟩,
  -- crpc 285: text-match 0.866
  ⟨{ code := "crpc", sec := "285", path := "" }, .at { act := "bnss", sec := 320, path := "" }⟩,
  -- crpc 29: text-match 0.627
  ⟨{ code := "crpc", sec := "29", path := "" }, .at { act := "bnss", sec := 23, path := "" }⟩,
  -- crpc 293: text-match 0.947
  ⟨{ code := "crpc", sec := "293", path := "" }, .at { act := "bnss", sec := 329, path := "" }⟩,
  -- crpc 300: text-match 0.986
  ⟨{ code := "crpc", sec := "300", path := "" }, .at { act := "bnss", sec := 337, path := "" }⟩,
  -- crpc 301: text-match 0.766
  ⟨{ code := "crpc", sec := "301", path := "" }, .at { act := "bnss", sec := 338, path := "" }⟩,
  -- crpc 302: text-match 0.972
  ⟨{ code := "crpc", sec := "302", path := "" }, .at { act := "bnss", sec := 339, path := "" }⟩,
  -- crpc 308: text-match 0.988
  ⟨{ code := "crpc", sec := "308", path := "" }, .at { act := "bnss", sec := 345, path := "" }⟩,
  -- crpc 319: text-match 1.0
  ⟨{ code := "crpc", sec := "319", path := "" }, .at { act := "bnss", sec := 358, path := "" }⟩,
  -- crpc 326: text-match 0.974
  ⟨{ code := "crpc", sec := "326", path := "" }, .at { act := "bnss", sec := 365, path := "" }⟩,
  -- crpc 330: text-match 0.861
  ⟨{ code := "crpc", sec := "330", path := "" }, .at { act := "bnss", sec := 369, path := "" }⟩,
  -- crpc 335: text-match 0.887
  ⟨{ code := "crpc", sec := "335", path := "" }, .at { act := "bnss", sec := 374, path := "" }⟩,
  -- crpc 340: text-match 1.0
  ⟨{ code := "crpc", sec := "340", path := "" }, .at { act := "bnss", sec := 379, path := "" }⟩,
  -- crpc 345: text-match 0.858
  ⟨{ code := "crpc", sec := "345", path := "" }, .at { act := "bnss", sec := 384, path := "" }⟩,
  -- crpc 346: text-match 1.0
  ⟨{ code := "crpc", sec := "346", path := "" }, .at { act := "bnss", sec := 385, path := "" }⟩,
  -- crpc 357: text-match 0.644
  ⟨{ code := "crpc", sec := "357", path := "" }, .at { act := "bnss", sec := 395, path := "" }⟩,
  -- crpc 360: text-match 0.97
  ⟨{ code := "crpc", sec := "360", path := "" }, .at { act := "bnss", sec := 401, path := "" }⟩,
  -- crpc 378: text-match 0.935
  ⟨{ code := "crpc", sec := "378", path := "" }, .at { act := "bnss", sec := 419, path := "" }⟩,
  -- crpc 407: text-match 0.967
  ⟨{ code := "crpc", sec := "407", path := "" }, .at { act := "bnss", sec := 447, path := "" }⟩,
  -- crpc 42: text-match 0.892
  ⟨{ code := "crpc", sec := "42", path := "" }, .at { act := "bnss", sec := 39, path := "" }⟩,
  -- crpc 421: text-match 0.985
  ⟨{ code := "crpc", sec := "421", path := "" }, .at { act := "bnss", sec := 461, path := "" }⟩,
  -- crpc 422: text-match 1.0
  ⟨{ code := "crpc", sec := "422", path := "" }, .at { act := "bnss", sec := 462, path := "" }⟩,
  -- crpc 438: text-match 0.608
  ⟨{ code := "crpc", sec := "438", path := "" }, .at { act := "bnss", sec := 482, path := "" }⟩,
  -- crpc 439: text-match 0.641
  ⟨{ code := "crpc", sec := "439", path := "" }, .at { act := "bnss", sec := 483, path := "" }⟩,
  -- crpc 445: text-match 0.682
  ⟨{ code := "crpc", sec := "445", path := "" }, .at { act := "bnss", sec := 490, path := "" }⟩,
  -- crpc 446: text-match 0.959
  ⟨{ code := "crpc", sec := "446", path := "" }, .at { act := "bnss", sec := 491, path := "" }⟩,
  -- crpc 447: text-match 0.913
  ⟨{ code := "crpc", sec := "447", path := "" }, .at { act := "bnss", sec := 493, path := "" }⟩,
  -- crpc 448: text-match 0.731
  ⟨{ code := "crpc", sec := "448", path := "" }, .at { act := "bnss", sec := 494, path := "" }⟩,
  -- crpc 457: text-match 0.976
  ⟨{ code := "crpc", sec := "457", path := "" }, .at { act := "bnss", sec := 503, path := "" }⟩,
  -- crpc 458: text-match 0.932
  ⟨{ code := "crpc", sec := "458", path := "" }, .at { act := "bnss", sec := 504, path := "" }⟩,
  -- crpc 459: text-match 0.885
  ⟨{ code := "crpc", sec := "459", path := "" }, .at { act := "bnss", sec := 505, path := "" }⟩,
  -- crpc 474: text-match 1.0
  ⟨{ code := "crpc", sec := "474", path := "" }, .at { act := "bnss", sec := 520, path := "" }⟩,
  -- crpc 475: text-match 0.922
  ⟨{ code := "crpc", sec := "475", path := "" }, .at { act := "bnss", sec := 521, path := "" }⟩,
  -- crpc 53: text-match 0.884
  ⟨{ code := "crpc", sec := "53", path := "" }, .at { act := "bnss", sec := 51, path := "" }⟩,
  -- crpc 53A: text-match 0.984
  ⟨{ code := "crpc", sec := "53A", path := "" }, .at { act := "bnss", sec := 52, path := "" }⟩,
  -- crpc 70: text-match 0.93
  ⟨{ code := "crpc", sec := "70", path := "" }, .at { act := "bnss", sec := 72, path := "" }⟩,
  -- crpc 71: text-match 0.983
  ⟨{ code := "crpc", sec := "71", path := "" }, .at { act := "bnss", sec := 73, path := "" }⟩,
  -- crpc 72: text-match 1.0
  ⟨{ code := "crpc", sec := "72", path := "" }, .at { act := "bnss", sec := 74, path := "" }⟩,
  -- crpc 73: text-match 1.0
  ⟨{ code := "crpc", sec := "73", path := "" }, .at { act := "bnss", sec := 75, path := "" }⟩,
  -- crpc 74: text-match 1.0
  ⟨{ code := "crpc", sec := "74", path := "" }, .at { act := "bnss", sec := 76, path := "" }⟩,
  -- crpc 75: text-match 1.0
  ⟨{ code := "crpc", sec := "75", path := "" }, .at { act := "bnss", sec := 77, path := "" }⟩,
  -- crpc 76: text-match 1.0
  ⟨{ code := "crpc", sec := "76", path := "" }, .at { act := "bnss", sec := 78, path := "" }⟩,
  -- crpc 77: text-match 1.0
  ⟨{ code := "crpc", sec := "77", path := "" }, .at { act := "bnss", sec := 79, path := "" }⟩,
  -- crpc 78: text-match 1.0
  ⟨{ code := "crpc", sec := "78", path := "" }, .at { act := "bnss", sec := 80, path := "" }⟩,
  -- crpc 79: text-match 1.0
  ⟨{ code := "crpc", sec := "79", path := "" }, .at { act := "bnss", sec := 81, path := "" }⟩,
  -- crpc 80: text-match 0.948
  ⟨{ code := "crpc", sec := "80", path := "" }, .at { act := "bnss", sec := 82, path := "(1)" }⟩,
  -- crpc 81: text-match 0.975
  ⟨{ code := "crpc", sec := "81", path := "" }, .at { act := "bnss", sec := 83, path := "" }⟩,
  -- crpc 82: text-match 0.952
  ⟨{ code := "crpc", sec := "82", path := "" }, .at { act := "bnss", sec := 84, path := "" }⟩,
  -- crpc 83: text-match 0.995
  ⟨{ code := "crpc", sec := "83", path := "" }, .at { act := "bnss", sec := 85, path := "" }⟩,
  -- crpc 84: text-match 1.0
  ⟨{ code := "crpc", sec := "84", path := "" }, .at { act := "bnss", sec := 87, path := "" }⟩,
  -- crpc 85: text-match 1.0
  ⟨{ code := "crpc", sec := "85", path := "" }, .at { act := "bnss", sec := 88, path := "" }⟩,
  -- crpc 86: text-match 1.0
  ⟨{ code := "crpc", sec := "86", path := "" }, .at { act := "bnss", sec := 89, path := "" }⟩,
  -- crpc 87: text-match 0.964
  ⟨{ code := "crpc", sec := "87", path := "" }, .at { act := "bnss", sec := 90, path := "" }⟩,
  -- crpc 88: text-match 0.906
  ⟨{ code := "crpc", sec := "88", path := "" }, .at { act := "bnss", sec := 91, path := "" }⟩,
  -- crpc 89: text-match 0.856
  ⟨{ code := "crpc", sec := "89", path := "" }, .at { act := "bnss", sec := 92, path := "" }⟩,
  -- crpc 93: text-match 0.939
  ⟨{ code := "crpc", sec := "93", path := "" }, .at { act := "bnss", sec := 96, path := "" }⟩,
  -- iea 123: text-match 1.0
  ⟨{ code := "iea", sec := "123", path := "" }, .at { act := "bsa", sec := 129, path := "" }⟩,
  -- iea 124: text-match 1.0
  ⟨{ code := "iea", sec := "124", path := "" }, .at { act := "bsa", sec := 130, path := "" }⟩,
  -- iea 125: text-match 0.868
  ⟨{ code := "iea", sec := "125", path := "" }, .at { act := "bsa", sec := 131, path := "" }⟩,
  -- iea 126: text-match 0.764
  ⟨{ code := "iea", sec := "126", path := "" }, .at { act := "bsa", sec := 132, path := "" }⟩,
  -- iea 26: reading; merged; BSA s.23 joins IEA ss.25 and 26
  ⟨{ code := "iea", sec := "26", path := "" }, .at { act := "bsa", sec := 23, path := "(2)" }⟩,
  -- iea 42: text-match 1.0
  ⟨{ code := "iea", sec := "42", path := "" }, .at { act := "bsa", sec := 36, path := "" }⟩,
  -- iea 45: text-match 0.877
  ⟨{ code := "iea", sec := "45", path := "" }, .at { act := "bsa", sec := 39, path := "" }⟩,
  -- iea 65B: text-match 0.726
  ⟨{ code := "iea", sec := "65B", path := "" }, .at { act := "bsa", sec := 63, path := "" }⟩,
  -- iea 74: text-match 0.788
  ⟨{ code := "iea", sec := "74", path := "" }, .at { act := "bsa", sec := 74, path := "" }⟩,
  -- iea 76: text-match 0.915
  ⟨{ code := "iea", sec := "76", path := "" }, .at { act := "bsa", sec := 75, path := "" }⟩,
  -- ipc 107: text-match 0.916
  ⟨{ code := "ipc", sec := "107", path := "" }, .at { act := "bns", sec := 45, path := "" }⟩,
  -- ipc 116: text-match 0.873
  ⟨{ code := "ipc", sec := "116", path := "" }, .at { act := "bns", sec := 56, path := "" }⟩,
  -- ipc 120A: reading; merged; BNS s.61 joins the definition (IPC s.120A) and the punishment (IPC s.120B)
  ⟨{ code := "ipc", sec := "120A", path := "" }, .at { act := "bns", sec := 61, path := "(1)" }⟩,
  -- ipc 120B: reading; merged
  ⟨{ code := "ipc", sec := "120B", path := "" }, .at { act := "bns", sec := 61, path := "(2)" }⟩,
  -- ipc 121: text-match 0.8
  ⟨{ code := "ipc", sec := "121", path := "" }, .at { act := "bns", sec := 147, path := "" }⟩,
  -- ipc 121A: text-match 0.87
  ⟨{ code := "ipc", sec := "121A", path := "" }, .at { act := "bns", sec := 148, path := "" }⟩,
  -- ipc 122: text-match 0.934
  ⟨{ code := "ipc", sec := "122", path := "" }, .at { act := "bns", sec := 149, path := "" }⟩,
  -- ipc 123: text-match 0.861
  ⟨{ code := "ipc", sec := "123", path := "" }, .at { act := "bns", sec := 150, path := "" }⟩,
  -- ipc 124: text-match 0.762
  ⟨{ code := "ipc", sec := "124", path := "" }, .at { act := "bns", sec := 151, path := "" }⟩,
  -- ipc 124A: reading; none; sedition: the BNS has no offence of bringing the Government into hatred or contempt or exciting disaffection towards it; s.152 (secession, armed rebellion, subversive activities, endangering sovereignty) is a different offence, though the Government's comparison table pairs the two
  ⟨{ code := "ipc", sec := "124A", path := "" }, .dropped⟩,
  -- ipc 125: text-match 0.689
  ⟨{ code := "ipc", sec := "125", path := "" }, .at { act := "bns", sec := 153, path := "" }⟩,
  -- ipc 126: text-match 0.747
  ⟨{ code := "ipc", sec := "126", path := "" }, .at { act := "bns", sec := 154, path := "" }⟩,
  -- ipc 127: text-match 0.865
  ⟨{ code := "ipc", sec := "127", path := "" }, .at { act := "bns", sec := 155, path := "" }⟩,
  -- ipc 128: reading; same words: public servant voluntarily allowing a State prisoner or prisoner of war to escape
  ⟨{ code := "ipc", sec := "128", path := "" }, .at { act := "bns", sec := 156, path := "" }⟩,
  -- ipc 129: text-match 0.899
  ⟨{ code := "ipc", sec := "129", path := "" }, .at { act := "bns", sec := 157, path := "" }⟩,
  -- ipc 130: text-match 0.833
  ⟨{ code := "ipc", sec := "130", path := "" }, .at { act := "bns", sec := 158, path := "" }⟩,
  -- ipc 149: text-match 0.898
  ⟨{ code := "ipc", sec := "149", path := "" }, .at { act := "bns", sec := 190, path := "" }⟩,
  -- ipc 153B: text-match 0.928
  ⟨{ code := "ipc", sec := "153B", path := "" }, .at { act := "bns", sec := 197, path := "" }⟩,
  -- ipc 161: reading; repealed; repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988
  ⟨{ code := "ipc", sec := "161", path := "" }, .repealedBefore⟩,
  -- ipc 162: reading; repealed; repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988
  ⟨{ code := "ipc", sec := "162", path := "" }, .repealedBefore⟩,
  -- ipc 163: reading; repealed; repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988
  ⟨{ code := "ipc", sec := "163", path := "" }, .repealedBefore⟩,
  -- ipc 164: reading; repealed; repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988
  ⟨{ code := "ipc", sec := "164", path := "" }, .repealedBefore⟩,
  -- ipc 165: reading; repealed; repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988
  ⟨{ code := "ipc", sec := "165", path := "" }, .repealedBefore⟩,
  -- ipc 166: text-match 0.882
  ⟨{ code := "ipc", sec := "166", path := "" }, .at { act := "bns", sec := 198, path := "" }⟩,
  -- ipc 166A: text-match 0.897
  ⟨{ code := "ipc", sec := "166A", path := "" }, .at { act := "bns", sec := 199, path := "" }⟩,
  -- ipc 168: text-match 0.789
  ⟨{ code := "ipc", sec := "168", path := "" }, .at { act := "bns", sec := 202, path := "" }⟩,
  -- ipc 171E: text-match 0.915
  ⟨{ code := "ipc", sec := "171E", path := "" }, .at { act := "bns", sec := 173, path := "" }⟩,
  -- ipc 171F: text-match 0.902
  ⟨{ code := "ipc", sec := "171F", path := "" }, .at { act := "bns", sec := 174, path := "" }⟩,
  -- ipc 174: text-match 0.933
  ⟨{ code := "ipc", sec := "174", path := "" }, .at { act := "bns", sec := 208, path := "" }⟩,
  -- ipc 175: text-match 0.792
  ⟨{ code := "ipc", sec := "175", path := "" }, .at { act := "bns", sec := 210, path := "" }⟩,
  -- ipc 176: text-match 0.85
  ⟨{ code := "ipc", sec := "176", path := "" }, .at { act := "bns", sec := 211, path := "" }⟩,
  -- ipc 177: text-match 0.874
  ⟨{ code := "ipc", sec := "177", path := "" }, .at { act := "bns", sec := 212, path := "" }⟩,
  -- ipc 178: text-match 0.912
  ⟨{ code := "ipc", sec := "178", path := "" }, .at { act := "bns", sec := 213, path := "" }⟩,
  -- ipc 179: text-match 0.865
  ⟨{ code := "ipc", sec := "179", path := "" }, .at { act := "bns", sec := 214, path := "" }⟩,
  -- ipc 180: text-match 0.808
  ⟨{ code := "ipc", sec := "180", path := "" }, .at { act := "bns", sec := 215, path := "" }⟩,
  -- ipc 182: text-match 0.977
  ⟨{ code := "ipc", sec := "182", path := "" }, .at { act := "bns", sec := 217, path := "" }⟩,
  -- ipc 186: text-match 0.775
  ⟨{ code := "ipc", sec := "186", path := "" }, .at { act := "bns", sec := 221, path := "" }⟩,
  -- ipc 187: text-match 0.899
  ⟨{ code := "ipc", sec := "187", path := "" }, .at { act := "bns", sec := 222, path := "" }⟩,
  -- ipc 188: text-match 0.95
  ⟨{ code := "ipc", sec := "188", path := "" }, .at { act := "bns", sec := 223, path := "" }⟩,
  -- ipc 193: text-match 0.859
  ⟨{ code := "ipc", sec := "193", path := "" }, .at { act := "bns", sec := 229, path := "" }⟩,
  -- ipc 194: text-match 0.745
  ⟨{ code := "ipc", sec := "194", path := "" }, .at { act := "bns", sec := 230, path := "" }⟩,
  -- ipc 195: text-match 0.936
  ⟨{ code := "ipc", sec := "195", path := "" }, .at { act := "bns", sec := 231, path := "" }⟩,
  -- ipc 196: text-match 0.818
  ⟨{ code := "ipc", sec := "196", path := "" }, .at { act := "bns", sec := 233, path := "" }⟩,
  -- ipc 198: text-match 0.868
  ⟨{ code := "ipc", sec := "198", path := "" }, .at { act := "bns", sec := 235, path := "" }⟩,
  -- ipc 199: text-match 0.881
  ⟨{ code := "ipc", sec := "199", path := "" }, .at { act := "bns", sec := 236, path := "" }⟩,
  -- ipc 20: text-match 0.652
  ⟨{ code := "ipc", sec := "20", path := "" }, .at { act := "bns", sec := 2, path := "(5)" }⟩,
  -- ipc 200: text-match 0.818
  ⟨{ code := "ipc", sec := "200", path := "" }, .at { act := "bns", sec := 237, path := "" }⟩,
  -- ipc 205: text-match 0.895
  ⟨{ code := "ipc", sec := "205", path := "" }, .at { act := "bns", sec := 242, path := "" }⟩,
  -- ipc 21: reading
  ⟨{ code := "ipc", sec := "21", path := "" }, .at { act := "bns", sec := 2, path := "(28)" }⟩,
  -- ipc 219: text-match 0.872
  ⟨{ code := "ipc", sec := "219", path := "" }, .at { act := "bns", sec := 257, path := "" }⟩,
  -- ipc 22: text-match 0.744
  ⟨{ code := "ipc", sec := "22", path := "" }, .at { act := "bns", sec := 2, path := "(21)" }⟩,
  -- ipc 224: text-match 0.897
  ⟨{ code := "ipc", sec := "224", path := "" }, .at { act := "bns", sec := 262, path := "" }⟩,
  -- ipc 228: text-match 0.884
  ⟨{ code := "ipc", sec := "228", path := "" }, .at { act := "bns", sec := 267, path := "" }⟩,
  -- ipc 24: text-match 0.656
  ⟨{ code := "ipc", sec := "24", path := "" }, .at { act := "bns", sec := 2, path := "(7)" }⟩,
  -- ipc 25: reading
  ⟨{ code := "ipc", sec := "25", path := "" }, .at { act := "bns", sec := 2, path := "(9)" }⟩,
  -- ipc 28: text-match 0.744
  ⟨{ code := "ipc", sec := "28", path := "" }, .at { act := "bns", sec := 2, path := "(4)" }⟩,
  -- ipc 297: text-match 0.796
  ⟨{ code := "ipc", sec := "297", path := "" }, .at { act := "bns", sec := 301, path := "" }⟩,
  -- ipc 30: text-match 0.859
  ⟨{ code := "ipc", sec := "30", path := "" }, .at { act := "bns", sec := 2, path := "(31)" }⟩,
  -- ipc 309: reading; none; the BNS has no general offence of attempting suicide; s.226 covers only an attempt made to compel or restrain a public servant
  ⟨{ code := "ipc", sec := "309", path := "" }, .dropped⟩,
  -- ipc 320: text-match 0.798
  ⟨{ code := "ipc", sec := "320", path := "" }, .at { act := "bns", sec := 116, path := "" }⟩,
  -- ipc 34: text-match 0.78
  ⟨{ code := "ipc", sec := "34", path := "" }, .at { act := "bns", sec := 3, path := "(5)" }⟩,
  -- ipc 354A: text-match 0.944
  ⟨{ code := "ipc", sec := "354A", path := "" }, .at { act := "bns", sec := 75, path := "" }⟩,
  -- ipc 354B: text-match 0.916
  ⟨{ code := "ipc", sec := "354B", path := "" }, .at { act := "bns", sec := 76, path := "" }⟩,
  -- ipc 354C: text-match 0.622
  ⟨{ code := "ipc", sec := "354C", path := "" }, .at { act := "bns", sec := 77, path := "" }⟩,
  -- ipc 354D: text-match 0.961
  ⟨{ code := "ipc", sec := "354D", path := "" }, .at { act := "bns", sec := 78, path := "" }⟩,
  -- ipc 359: text-match 0.908
  ⟨{ code := "ipc", sec := "359", path := "" }, .at { act := "bns", sec := 137, path := "(1)" }⟩,
  -- ipc 360: text-match 0.73
  ⟨{ code := "ipc", sec := "360", path := "" }, .at { act := "bns", sec := 137, path := "(1)(a)" }⟩,
  -- ipc 361: text-match 0.677
  ⟨{ code := "ipc", sec := "361", path := "" }, .at { act := "bns", sec := 137, path := "" }⟩,
  -- ipc 362: text-match 0.913
  ⟨{ code := "ipc", sec := "362", path := "" }, .at { act := "bns", sec := 138, path := "" }⟩,
  -- ipc 363: reading; merged; BNS s.137 joins the definition (IPC ss.359-361) and the punishment
  ⟨{ code := "ipc", sec := "363", path := "" }, .at { act := "bns", sec := 137, path := "(2)" }⟩,
  -- ipc 363A: text-match 0.711
  ⟨{ code := "ipc", sec := "363A", path := "" }, .at { act := "bns", sec := 139, path := "" }⟩,
  -- ipc 364: text-match 0.652
  ⟨{ code := "ipc", sec := "364", path := "" }, .at { act := "bns", sec := 140, path := "" }⟩,
  -- ipc 364A: text-match 0.845
  ⟨{ code := "ipc", sec := "364A", path := "" }, .at { act := "bns", sec := 140, path := "(2)" }⟩,
  -- ipc 365: text-match 0.607
  ⟨{ code := "ipc", sec := "365", path := "" }, .at { act := "bns", sec := 140, path := "(3)" }⟩,
  -- ipc 366: text-match 0.929
  ⟨{ code := "ipc", sec := "366", path := "" }, .at { act := "bns", sec := 87, path := "" }⟩,
  -- ipc 366A: reading; broadened; minor girl became "child"
  ⟨{ code := "ipc", sec := "366A", path := "" }, .at { act := "bns", sec := 96, path := "" }⟩,
  -- ipc 366B: reading; broadened; adds boys under eighteen
  ⟨{ code := "ipc", sec := "366B", path := "" }, .at { act := "bns", sec := 141, path := "" }⟩,
  -- ipc 367: text-match 0.786
  ⟨{ code := "ipc", sec := "367", path := "" }, .at { act := "bns", sec := 140, path := "(4)" }⟩,
  -- ipc 368: text-match 0.902
  ⟨{ code := "ipc", sec := "368", path := "" }, .at { act := "bns", sec := 142, path := "" }⟩,
  -- ipc 369: text-match 0.848
  ⟨{ code := "ipc", sec := "369", path := "" }, .at { act := "bns", sec := 97, path := "" }⟩,
  -- ipc 370: text-match 0.907
  ⟨{ code := "ipc", sec := "370", path := "" }, .at { act := "bns", sec := 143, path := "" }⟩,
  -- ipc 370A: text-match 0.871
  ⟨{ code := "ipc", sec := "370A", path := "" }, .at { act := "bns", sec := 144, path := "" }⟩,
  -- ipc 371: text-match 0.875
  ⟨{ code := "ipc", sec := "371", path := "" }, .at { act := "bns", sec := 145, path := "" }⟩,
  -- ipc 372: text-match 0.924
  ⟨{ code := "ipc", sec := "372", path := "" }, .at { act := "bns", sec := 98, path := "" }⟩,
  -- ipc 373: text-match 0.831
  ⟨{ code := "ipc", sec := "373", path := "" }, .at { act := "bns", sec := 99, path := "" }⟩,
  -- ipc 375: reading
  ⟨{ code := "ipc", sec := "375", path := "" }, .at { act := "bns", sec := 63, path := "" }⟩,
  -- ipc 376: reading
  ⟨{ code := "ipc", sec := "376", path := "" }, .at { act := "bns", sec := 64, path := "" }⟩,
  -- ipc 376A: text-match 1.0
  ⟨{ code := "ipc", sec := "376A", path := "" }, .at { act := "bns", sec := 66, path := "" }⟩,
  -- ipc 376AB: text-match 0.874
  ⟨{ code := "ipc", sec := "376AB", path := "" }, .at { act := "bns", sec := 65, path := "" }⟩,
  -- ipc 376B: text-match 0.917
  ⟨{ code := "ipc", sec := "376B", path := "" }, .at { act := "bns", sec := 67, path := "" }⟩,
  -- ipc 376C: text-match 0.941
  ⟨{ code := "ipc", sec := "376C", path := "" }, .at { act := "bns", sec := 68, path := "" }⟩,
  -- ipc 376D: text-match 0.93
  ⟨{ code := "ipc", sec := "376D", path := "" }, .at { act := "bns", sec := 70, path := "(1)" }⟩,
  -- ipc 376DA: text-match 0.774
  ⟨{ code := "ipc", sec := "376DA", path := "" }, .at { act := "bns", sec := 70, path := "(2)" }⟩,
  -- ipc 376DB: text-match 0.809
  ⟨{ code := "ipc", sec := "376DB", path := "" }, .at { act := "bns", sec := 70, path := "(2)" }⟩,
  -- ipc 376E: text-match 0.998
  ⟨{ code := "ipc", sec := "376E", path := "" }, .at { act := "bns", sec := 71, path := "" }⟩,
  -- ipc 378: text-match 0.924
  ⟨{ code := "ipc", sec := "378", path := "" }, .at { act := "bns", sec := 303, path := "" }⟩,
  -- ipc 379: reading; merged
  ⟨{ code := "ipc", sec := "379", path := "" }, .at { act := "bns", sec := 303, path := "(2)" }⟩,
  -- ipc 380: reading; broadened; adds means of transport and places of worship
  ⟨{ code := "ipc", sec := "380", path := "" }, .at { act := "bns", sec := 305, path := "" }⟩,
  -- ipc 381: text-match 0.85
  ⟨{ code := "ipc", sec := "381", path := "" }, .at { act := "bns", sec := 306, path := "" }⟩,
  -- ipc 403: text-match 0.97
  ⟨{ code := "ipc", sec := "403", path := "" }, .at { act := "bns", sec := 314, path := "" }⟩,
  -- ipc 404: text-match 0.955
  ⟨{ code := "ipc", sec := "404", path := "" }, .at { act := "bns", sec := 315, path := "" }⟩,
  -- ipc 411: text-match 0.724
  ⟨{ code := "ipc", sec := "411", path := "" }, .at { act := "bns", sec := 317, path := "(2)" }⟩,
  -- ipc 414: text-match 0.805
  ⟨{ code := "ipc", sec := "414", path := "" }, .at { act := "bns", sec := 317, path := "(5)" }⟩,
  -- ipc 416: text-match 0.956
  ⟨{ code := "ipc", sec := "416", path := "" }, .at { act := "bns", sec := 319, path := "" }⟩,
  -- ipc 420: text-match 0.71
  ⟨{ code := "ipc", sec := "420", path := "" }, .at { act := "bns", sec := 318, path := "(4)" }⟩,
  -- ipc 421: text-match 0.906
  ⟨{ code := "ipc", sec := "421", path := "" }, .at { act := "bns", sec := 320, path := "" }⟩,
  -- ipc 422: text-match 0.865
  ⟨{ code := "ipc", sec := "422", path := "" }, .at { act := "bns", sec := 321, path := "" }⟩,
  -- ipc 423: text-match 0.957
  ⟨{ code := "ipc", sec := "423", path := "" }, .at { act := "bns", sec := 322, path := "" }⟩,
  -- ipc 424: text-match 0.947
  ⟨{ code := "ipc", sec := "424", path := "" }, .at { act := "bns", sec := 323, path := "" }⟩,
  -- ipc 425: text-match 0.901
  ⟨{ code := "ipc", sec := "425", path := "" }, .at { act := "bns", sec := 324, path := "" }⟩,
  -- ipc 434: reading; merged; BNS s.326 joins the forms of mischief in IPC ss.430-438; clause (e) is the land-mark one
  ⟨{ code := "ipc", sec := "434", path := "" }, .at { act := "bns", sec := 326, path := "(e)" }⟩,
  -- ipc 454: text-match 0.823
  ⟨{ code := "ipc", sec := "454", path := "" }, .at { act := "bns", sec := 331, path := "(3)" }⟩,
  -- ipc 463: text-match 0.832
  ⟨{ code := "ipc", sec := "463", path := "" }, .at { act := "bns", sec := 336, path := "(1)" }⟩,
  -- ipc 464: text-match 0.931
  ⟨{ code := "ipc", sec := "464", path := "" }, .at { act := "bns", sec := 335, path := "" }⟩,
  -- ipc 471: reading; merged
  ⟨{ code := "ipc", sec := "471", path := "" }, .at { act := "bns", sec := 340, path := "(2)" }⟩,
  -- ipc 479: reading; merged
  ⟨{ code := "ipc", sec := "479", path := "" }, .at { act := "bns", sec := 345, path := "(1)" }⟩,
  -- ipc 494: text-match 0.943
  ⟨{ code := "ipc", sec := "494", path := "" }, .at { act := "bns", sec := 82, path := "" }⟩,
  -- ipc 495: text-match 0.704
  ⟨{ code := "ipc", sec := "495", path := "" }, .at { act := "bns", sec := 82, path := "(2)" }⟩,
  -- ipc 498A: reading; split; the offence is BNS s.85; the Explanation defining "cruelty" is BNS s.86
  ⟨{ code := "ipc", sec := "498A", path := "" }, .at { act := "bns", sec := 85, path := "" }⟩,
  -- ipc 506: text-match 0.657
  ⟨{ code := "ipc", sec := "506", path := "" }, .at { act := "bns", sec := 351, path := "(3)" }⟩,
  -- ipc 509: text-match 0.87
  ⟨{ code := "ipc", sec := "509", path := "" }, .at { act := "bns", sec := 79, path := "" }⟩,
  -- ipc 63: text-match 0.813
  ⟨{ code := "ipc", sec := "63", path := "" }, .at { act := "bns", sec := 8, path := "(1)" }⟩,
  -- ipc 64: text-match 0.749
  ⟨{ code := "ipc", sec := "64", path := "" }, .at { act := "bns", sec := 8, path := "(2)(b)" }⟩,
  -- ipc 65: text-match 0.728
  ⟨{ code := "ipc", sec := "65", path := "" }, .at { act := "bns", sec := 8, path := "(3)" }⟩,
  -- ipc 68: text-match 0.727
  ⟨{ code := "ipc", sec := "68", path := "" }, .at { act := "bns", sec := 8, path := "(6)(a)" }⟩,
  -- ipc 69: text-match 0.852
  ⟨{ code := "ipc", sec := "69", path := "" }, .at { act := "bns", sec := 8, path := "(6)(b)" }⟩,
  -- ipc 70: text-match 0.854
  ⟨{ code := "ipc", sec := "70", path := "" }, .at { act := "bns", sec := 8, path := "(7)" }⟩]

/-- The sections each repealed code had (repealed ones included), as parsed from India Code. -/
def oldIndex : OldIndex := [
  ("ipc", ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "29A", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "52A", "53", "53A", "54", "55", "55A", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "108A", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "120A", "120B", "121", "121A", "122", "123", "124", "124A", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "138A", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "153A", "153AA", "153B", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "165A", "166", "166A", "166B", "167", "168", "169", "170", "171", "171A", "171B", "171C", "171D", "171E", "171F", "171G", "171H", "171I", "172", "173", "174", "174A", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "195A", "196", "197", "198", "199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "211", "212", "213", "214", "215", "216", "216A", "216B", "217", "218", "219", "220", "221", "222", "223", "224", "225", "225A", "225B", "226", "227", "228", "228A", "229", "229A", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "260", "261", "262", "263", "263A", "264", "265", "266", "267", "268", "269", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "290", "291", "292", "293", "294", "294A", "295", "295A", "296", "297", "298", "299", "300", "301", "302", "303", "304", "304A", "304B", "305", "306", "307", "308", "309", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "320", "321", "322", "323", "324", "325", "326", "326A", "326B", "327", "328", "329", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "350", "351", "352", "353", "354", "354A", "354B", "354C", "354D", "355", "356", "357", "358", "359", "360", "361", "362", "363", "363A", "364", "364A", "365", "366", "366A", "366B", "367", "368", "369", "370", "370A", "371", "372", "373", "374", "375", "376", "376A", "376AB", "376B", "376C", "376D", "376DA", "376DB", "376E", "377", "378", "379", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "410", "411", "412", "413", "414", "415", "416", "417", "418", "419", "420", "421", "422", "423", "424", "425", "426", "427", "428", "429", "430", "431", "432", "433", "434", "435", "436", "437", "438", "439", "440", "441", "442", "443", "444", "445", "446", "447", "448", "449", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "460", "461", "462", "463", "464", "465", "466", "467", "468", "469", "470", "471", "472", "473", "474", "475", "476", "477", "477A", "478", "479", "480", "481", "482", "483", "484", "485", "486", "487", "488", "489", "489A", "489B", "489C", "489D", "489E", "490", "491", "492", "493", "494", "495", "496", "497", "498", "498A", "499", "500", "501", "502", "503", "504", "505", "506", "507", "508", "509", "510", "511"]),
  ("crpc", ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "25A", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "41A", "41B", "41C", "41D", "42", "43", "44", "45", "46", "47", "48", "49", "50", "50A", "51", "52", "53", "53A", "54", "54A", "55", "55A", "56", "57", "58", "59", "60", "60A", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "105A", "105B", "105C", "105D", "105E", "105F", "105G", "105H", "105J", "105K", "105L", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "144A", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "164A", "165", "166", "166A", "166B", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "195A", "196", "197", "198", "198A", "198B", "199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "260", "261", "262", "263", "264", "265", "265A", "265B", "265C", "265D", "265E", "265F", "265G", "265H", "265J", "265K", "265L", "266", "267", "268", "269", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "290", "291", "291A", "292", "293", "294", "295", "296", "297", "298", "299", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "310", "311", "311A", "312", "313", "314", "315", "316", "317", "318", "319", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "350", "351", "352", "353", "354", "355", "356", "357", "357A", "357B", "357C", "358", "359", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "410", "411", "412", "413", "414", "415", "416", "417", "418", "419", "420", "421", "422", "423", "424", "425", "426", "427", "428", "429", "430", "431", "432", "433", "433A", "434", "435", "436", "436A", "437", "437A", "438", "439", "440", "441", "441A", "442", "443", "444", "445", "446", "446A", "447", "448", "449", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "460", "461", "462", "463", "464", "465", "466", "467", "468", "469", "470", "471", "472", "473", "474", "475", "476", "477", "478", "479", "480", "481", "482", "483", "484"]),
  ("iea", ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "22A", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "45A", "46", "47", "47A", "48", "49", "50", "51", "52", "53", "53A", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "65A", "65B", "66", "67", "67A", "68", "69", "70", "71", "72", "73", "73A", "74", "75", "76", "77", "78", "79", "80", "81", "81A", "82", "83", "84", "85", "85A", "85B", "85C", "87", "88", "88A", "89", "90", "90A", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "111A", "112", "113", "113A", "113B", "114", "114A", "114B", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167"])]

/-- Every successor the concordance names exists in the new code. -/
theorem successors_exist : concordance.all (·.succ.exists IndiaLaw.index) = true := by decide +kernel

/-- Every old provision in the concordance existed in its code. -/
theorem olds_known : concordance.all (fun r => oldIndex.has r.old) = true := by decide +kernel

/-- (code, old chapter, new code, new chapter), for the chapters other Acts cite. -/
def chapterConcordance : List (String × String × String × String) := [
  ("ipc", "III", "bns", "II"),
  ("ipc", "IV", "bns", "III"),
  ("ipc", "V", "bns", "IV"),
  ("ipc", "VA", "bns", "IV"),
  ("ipc", "IX", "bns", "XII"),
  ("ipc", "IXA", "bns", "IX"),
  ("ipc", "XII", "bns", "X"),
  ("ipc", "XVI", "bns", "VI"),
  ("ipc", "XVII", "bns", "XVII"),
  ("ipc", "XXII", "bns", "XIX"),
  ("ipc", "XXIII", "bns", "IV"),
  ("crpc", "VIII", "bnss", "IX"),
  ("crpc", "IX", "bnss", "X"),
  ("crpc", "XII", "bnss", "XIII"),
  ("crpc", "XXIA", "bnss", "XXIII"),
  ("crpc", "XXIII", "bnss", "XXV"),
  ("crpc", "XXVI", "bnss", "XXVIII"),
  ("crpc", "XXIX", "bnss", "XXXI"),
  ("crpc", "XXX", "bnss", "XXXII"),
  ("crpc", "XXXIV", "bnss", "XXXVI"),
  ("crpc", "XXXV", "bnss", "XXXVII"),
  ("crpc", "XXXVI", "bnss", "XXXVIII")]

def newChapters : List (String × List String) := [
  ("bns", ["I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X", "XI", "XII", "XIII", "XIV", "XV", "XVI", "XVII", "XVIII", "XIX", "XX"]),
  ("bnss", ["I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X", "XI", "XII", "XIII", "XIV", "XV", "XVI", "XVII", "XVIII", "XIX", "XX", "XXI", "XXII", "XXIII", "XXIV", "XXV", "XXVI", "XXVII", "XXVIII", "XXIX", "XXX", "XXXI", "XXXII", "XXXIII", "XXXIV", "XXXV", "XXXVI", "XXXVII", "XXXVIII", "XXXIX"]),
  ("bsa", ["I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X", "XI", "XII"])]

theorem chapters_exist : chapterConcordance.all (fun c =>
    match newChapters.find? (·.1 == c.2.2.1) with
    | some (_, cs) => cs.contains c.2.2.2
    | none => false) = true := by decide +kernel

end IndiaLaw.Stale
