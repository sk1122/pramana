import IndiaLaw.Stale.Concordance
import IndiaLaw.Stale.Cites1
import IndiaLaw.Stale.Cites2
import IndiaLaw.Stale.Cites3
import IndiaLaw.Stale.Cites4
import IndiaLaw.Stale.Cites5
import IndiaLaw.Stale.Cites6
import IndiaLaw.Stale.Cites7
import IndiaLaw.Stale.Cites8
import IndiaLaw.Stale.Cites9
import IndiaLaw.Stale.Cites10
import IndiaLaw.Stale.Cites11

/-!
# Citations of the repealed criminal codes in other central Acts

1466 citations in the central text of 402 Acts (state amendments left out):
990 cited sections with a successor that exists, 20 with none, 151 cited chapters (all with a
successor), 711 citations of a whole code, 59 of the Code of Criminal Procedure, 1898 (not mapped). Each part's theorems prove which are
live and which are dead, given the concordance. Whether a provision has a successor is a reading
(data/concordance/checked.tsv), not a theorem.
-/

namespace IndiaLaw.Stale
open IndiaLaw

def staleFaults : List Fault := [
  { family := .outdated, kind := "cites a provision with no successor: central-provinces-court-of-wards-act-1899 s.19", loc := { act := "central-provinces-court-of-wards-act-1899", sec := 19 }, words := "sections 161, 162, 163, 164 and 165 of the Indian Penal Code (XLV of 1860)", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: central-provinces-court-of-wards-act-1899 s.19", loc := { act := "central-provinces-court-of-wards-act-1899", sec := 19 }, words := "sections 161, 162, 163, 164 and 165 of the Indian Penal Code (XLV of 1860)", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: central-provinces-court-of-wards-act-1899 s.19", loc := { act := "central-provinces-court-of-wards-act-1899", sec := 19 }, words := "sections 161, 162, 163, 164 and 165 of the Indian Penal Code (XLV of 1860)", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: central-provinces-court-of-wards-act-1899 s.19", loc := { act := "central-provinces-court-of-wards-act-1899", sec := 19 }, words := "sections 161, 162, 163, 164 and 165 of the Indian Penal Code (XLV of 1860)", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: central-provinces-court-of-wards-act-1899 s.19", loc := { act := "central-provinces-court-of-wards-act-1899", sec := 19 }, words := "sections 161, 162, 163, 164 and 165 of the Indian Penal Code (XLV of 1860)", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: commission-of-sati-prevention-act-1987 s.22", loc := { act := "commission-of-sati-prevention-act-1987", sec := 22 }, words := "section 309 of the Indian Penal Code", reason := "the BNS has no general offence of attempting suicide; s.226 covers only an attempt made to compel or restrain a public servant", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: immoral-traffic-prevention-act-1956 s.22A", loc := { act := "immoral-traffic-prevention-act-1956", sec := 22 }, words := "sub-section (1) of section 16, of the Code of Criminal Procedure, 1973 (2 of 1974)", reason := "Courts of Metropolitan Magistrates: abolished; the BNSS has no Metropolitan Magistrates", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: indian-telegraph-act-1885 s.31", loc := { act := "indian-telegraph-act-1885", sec := 31 }, words := "sections 161, 162, 163, 164 and 165 of the Indian Penal Code (45 of 1860)", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: indian-telegraph-act-1885 s.31", loc := { act := "indian-telegraph-act-1885", sec := 31 }, words := "sections 161, 162, 163, 164 and 165 of the Indian Penal Code (45 of 1860)", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: indian-telegraph-act-1885 s.31", loc := { act := "indian-telegraph-act-1885", sec := 31 }, words := "sections 161, 162, 163, 164 and 165 of the Indian Penal Code (45 of 1860)", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: indian-telegraph-act-1885 s.31", loc := { act := "indian-telegraph-act-1885", sec := 31 }, words := "sections 161, 162, 163, 164 and 165 of the Indian Penal Code (45 of 1860)", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: indian-telegraph-act-1885 s.31", loc := { act := "indian-telegraph-act-1885", sec := 31 }, words := "sections 161, 162, 163, 164 and 165 of the Indian Penal Code (45 of 1860)", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: insecticides-act-1968 s.31A", loc := { act := "insecticides-act-1968", sec := 31 }, words := "sub-section (1) of section 16 of the Code of Criminal Procedure, 1973 (2 of 1974)", reason := "Courts of Metropolitan Magistrates: abolished; the BNSS has no Metropolitan Magistrates", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: legal-metrology-act-2009 s.51", loc := { act := "legal-metrology-act-2009", sec := 51 }, words := "section 153 of the Code of Criminal Procedure, 1973 (2 of 1974)", reason := "inspection of weights and measures by the police: no such power in the BNSS (the word \"weights\" does not occur in it)", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: mental-healthcare-act-2017 s.2", loc := { act := "mental-healthcare-act-2017", sec := 2 }, words := "clause (k) of section 2 of the Code of Criminal Procedure, 1973 (2 of 1974)", reason := "metropolitan area: the BNSS has no metropolitan areas (the word \"Metropolitan\" does not occur in it)", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: mental-healthcare-act-2017 s.115", loc := { act := "mental-healthcare-act-2017", sec := 115 }, words := "section 309 of the Indian Penal Code (45 of 1860)", reason := "the BNS has no general offence of attempting suicide; s.226 covers only an attempt made to compel or restrain a public servant", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: national-investigation-agency-act-2008 s.26", loc := { act := "national-investigation-agency-act-2008", sec := 26 }, words := "sections 121 to 130 (both inclusive); Sections 370 and 370A of Chapter XVI of the Indian Penal Code (45 of 1860)", reason := "sedition: the BNS has no offence of bringing the Government into hatred or contempt or exciting disaffection towards it; s.152 (secession, armed rebellion, subversive activities, endangering sovereignty) is a different offence, though the Government's comparison table pairs the two", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: prevention-of-corruption-act-1988 s.30", loc := { act := "prevention-of-corruption-act-1988", sec := 30 }, words := "sections 161 to 163A of the Indian Penal Code", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: railways-act-1989 s.188", loc := { act := "railways-act-1989", sec := 188 }, words := "section 161 of the Indian Penal Code (45 of 1860)", reason := "repealed by the Prevention of Corruption Act, 1988 (49 of 1988), s.31, in force 9 September 1988", basis := .reading },
  { family := .outdated, kind := "cites a provision with no successor: union-territories-separation-of-judicial-and-executive-functions-act-1969 s.9", loc := { act := "union-territories-separation-of-judicial-and-executive-functions-act-1969", sec := 9 }, words := "section 124A of the Indian Penal Code", reason := "sedition: the BNS has no offence of bringing the Government into hatred or contempt or exciting disaffection towards it; s.152 (secession, armed rebellion, subversive activities, endangering sovereignty) is a different offence, though the Government's comparison table pairs the two", basis := .reading }]

end IndiaLaw.Stale
