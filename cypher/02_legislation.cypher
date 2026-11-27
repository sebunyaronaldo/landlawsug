// 02_legislation.cypher
// Legislation nodes and amendment relationships.
// Sources (ULII PDFs, legislation as at 31 December 2023):
//   Land Act (Chapter 236)                    — FRBR URI /akn/ug/act/1998/16/eng@2023-12-31
//   Constitution of the Republic of Uganda    — FRBR URI /akn/ug/act/statute/1995/constitution/eng@2023-12-31
//   Registration of Titles Act (Chapter 240)  — FRBR URI /akn/ug/act/ord/1922/22/eng@2023-12-31
//   Mortgage Act (Chapter 239)                — FRBR URI /akn/ug/act/2009/8/eng@2023-12-31
//   Condominium Property Act (Chapter 234)    — FRBR URI /akn/ug/act/2001/4/eng@2023-12-31
//   Survey Act (Chapter 241)                  — FRBR URI /akn/ug/act/ord/1939/12/eng@2023-12-31
//   Physical Planning Act, 2010 (Chapter 142) — FRBR URI /akn/ug/act/2010/8/eng@2023-12-31

// ---------------------------------------------------------------------------
// Constitution — facts from page 1 and the opening notes.
// In scope: Chapter Fifteen (Land and environment) and Article 26 only.
// Its amending Acts are not included: they do not concern land.
// ---------------------------------------------------------------------------
MERGE (c:Legislation {id: 'constitution-1995'})
SET c.title            = 'Constitution of the Republic of Uganda',
    c.type             = 'Constitution',
    c.yearEnacted      = 1995,
    c.commencementDate = date('1995-10-08'),
    c.status           = 'InForce',
    c.sourceUrl        = 'https://ulii.org/en/akn/ug/act/statute/1995/constitution/eng@2023-12-31',
    c.sourceVersion    = '2023-12-31';

// ---------------------------------------------------------------------------
// Land Act — facts from page 1 and the heading of the Act (page 5)
// ---------------------------------------------------------------------------
MERGE (l:Legislation {id: 'land-act'})
SET l.title            = 'Land Act',
    l.type             = 'Act',
    l.actNumber        = 'Act 16 of 1998',
    l.yearEnacted      = 1998,
    l.commencementDate = date('1998-07-02'),
    l.chapter          = 'Cap. 236',
    l.chapterEdition   = '2023 Revised Edition',
    l.formerChapter    = 'Cap. 227 (2000 Revised Edition)',
    l.longTitle        = 'An Act to provide for the tenure, ownership and management of land and for related matters.',
    l.status           = 'InForce',
    l.sourceUrl        = 'https://ulii.org/akn/ug/act/1998/16/eng@2023-12-31',
    l.sourceVersion    = '2023-12-31';

// ---------------------------------------------------------------------------
// Amending Acts — from the amendment notes at the start of the Land Act (page 5).
// Their facts come from the Land Act PDF, so sourceUrl points to it.
// ---------------------------------------------------------------------------
UNWIND [
  {id: 'land-amendment-act-2001', title: 'Land (Amendment) Act, 2001', actNumber: 'Act 3 of 2001',  year: 2001, effective: '2000-07-02'},
  {id: 'land-amendment-act-2004', title: 'Land (Amendment) Act, 2004', actNumber: 'Act 1 of 2004',  year: 2004, effective: '2004-03-18'},
  {id: 'land-amendment-act-2010', title: 'Land (Amendment) Act, 2010', actNumber: 'Act 1 of 2010',  year: 2010, effective: '2010-02-12'},
  {id: 'law-revision-misc-amendments-act-2023', title: 'Law Revision (Miscellaneous Amendments) Act, 2023', actNumber: 'Act 17 of 2023', year: 2023, effective: '2023-07-28'}
] AS row
MERGE (a:Legislation {id: row.id})
SET a.title         = row.title,
    a.type          = 'AmendmentAct',
    a.actNumber     = row.actNumber,
    a.yearEnacted   = row.year,
    a.sourceUrl     = 'https://ulii.org/akn/ug/act/1998/16/eng@2023-12-31',
    a.sourceVersion = '2023-12-31'
WITH a, row
MATCH (l:Legislation {id: 'land-act'})
MERGE (a)-[r:AMENDS]->(l)
SET r.effectiveDate = date(row.effective);

// ---------------------------------------------------------------------------
// Registration of Titles Act — facts from page 1 and the heading of the Act
// ---------------------------------------------------------------------------
MERGE (r:Legislation {id: 'registration-of-titles-act'})
SET r.title            = 'Registration of Titles Act',
    r.type             = 'Act',
    r.actNumber        = 'Ordinance 22 of 1922',
    r.yearEnacted      = 1922,
    r.commencementDate = date('1924-05-01'),
    r.chapter          = 'Cap. 240',
    r.chapterEdition   = '2023 Revised Edition',
    r.formerChapter    = 'Cap. 230 (2000 Revised Edition)',
    r.longTitle        = 'An Act to provide for the transfer of land and the registration of titles.',
    r.status           = 'InForce',
    r.sourceUrl        = 'https://ulii.org/en/akn/ug/act/ord/1922/22/eng@2023-12-31',
    r.sourceVersion    = '2023-12-31';

// Mortgage Act — facts from page 1 and the heading of the Act (page 4).
// "[Act 8/2009; S.I. 44/2011]": enacted after the 2000 revision, so there is no former chapter.
// The heading lists no amendments.
MERGE (m:Legislation {id: 'mortgage-act'})
SET m.title            = 'Mortgage Act',
    m.type             = 'Act',
    m.actNumber        = 'Act 8 of 2009',
    m.yearEnacted      = 2009,
    m.commencementDate = date('2011-09-02'),   // "Commenced on 2 September 2011 by Mortgage Act (Commencement) Instrument, 2011"
    m.chapter          = 'Cap. 239',
    m.chapterEdition   = '2023 Revised Edition',
    m.longTitle        = 'An Act to provide for the creation of mortgages; to provide for the duties of mortgagors and mortgagees regarding mortgages; to provide for mortgages for matrimonial homes; to make mortgages take effect only as security; to provide for priority, tacking, consolidation and variation of mortgages; to provide for suits by mortgagors, the discharge of mortgages, covenants, conditions implied in every mortgage; to provide for remedies of mortgagors and mortgagees in respect of mortgages; to provide for the power of court in respect of mortgages and for related matters.',
    m.status           = 'InForce',
    m.sourceUrl        = 'https://ulii.org/en/akn/ug/act/2009/8/eng@2023-12-31',
    m.sourceVersion    = '2023-12-31';

// Amendments recorded in the RTA notes
UNWIND [
  {from: 'mortgage-act',                          effective: '2011-09-02'},
  {from: 'law-revision-misc-amendments-act-2023', effective: '2023-07-28'}
] AS row
MATCH (a:Legislation {id: row.from}), (r:Legislation {id: 'registration-of-titles-act'})
MERGE (a)-[x:AMENDS]->(r)
SET x.effectiveDate = date(row.effective);

// ---------------------------------------------------------------------------
// Land Acquisition Act — facts from page 1 and the heading of the Act (page 3)
//   FRBR URI /akn/ug/act/1965/14/eng@2023-12-31
// ---------------------------------------------------------------------------
MERGE (q:Legislation {id: 'land-acquisition-act'})
SET q.title            = 'Land Acquisition Act',
    q.type             = 'Act',
    q.actNumber        = 'Act 14 of 1965',
    q.yearEnacted      = 1965,
    q.commencementDate = date('1965-07-02'),
    q.chapter          = 'Cap. 235',
    q.chapterEdition   = '2023 Revised Edition',
    q.formerChapter    = 'Cap. 226 (2000 Revised Edition)',
    q.longTitle        = 'An Act to provide for the compulsory acquisition of land for public purposes and for related matters.',
    q.status           = 'InForce',
    q.sourceUrl        = 'https://ulii.org/en/akn/ug/act/1965/14/eng@2023-12-31',
    q.sourceVersion    = '2023-12-31';

// Amendment recorded in the Land Acquisition Act notes
MATCH (a:Legislation {id: 'law-revision-misc-amendments-act-2023'}), (q:Legislation {id: 'land-acquisition-act'})
MERGE (a)-[x:AMENDS]->(q)
SET x.effectiveDate = date('2023-07-28');

// ---------------------------------------------------------------------------
// Condominium Property Act — facts from page 1 and the heading of the Act (page 4).
// "[Act 4/2001]": enacted after the 2000 revision, so there is no former chapter; no amendments listed.
// ---------------------------------------------------------------------------
MERGE (c:Legislation {id: 'condominium-property-act'})
SET c.title            = 'Condominium Property Act',
    c.type             = 'Act',
    c.actNumber        = 'Act 4 of 2001',
    c.yearEnacted      = 2001,
    c.commencementDate = date('2001-02-23'),
    c.chapter          = 'Cap. 234',
    c.chapterEdition   = '2023 Revised Edition',
    // "ofthose" in the PDF text layer is a missing space, written here as "of those"
    c.longTitle        = 'An Act to provide for the division of buildings into units and common property; to provide for individual ownership of those units by issuance of certificates of title in relation to the units; to provide for ownership of common property by proprietors of units as tenants in common; to provide for the use and management of the units and common property and for related matters.',
    c.status           = 'InForce',
    c.sourceUrl        = 'https://ulii.org/en/akn/ug/act/2001/4/eng@2023-12-31',
    c.sourceVersion    = '2023-12-31';

// ---------------------------------------------------------------------------
// Survey Act — facts from page 1 and the heading of the Act (page 4).
// The heading gives no Act number; "Ordinance 12 of 1939" is read from the FRBR URI (ord/1939/12),
// the same way as the Registration of Titles Act.
// ---------------------------------------------------------------------------
MERGE (v:Legislation {id: 'survey-act'})
SET v.title            = 'Survey Act',
    v.type             = 'Act',
    v.actNumber        = 'Ordinance 12 of 1939',
    v.yearEnacted      = 1939,
    v.commencementDate = date('1939-05-31'),
    v.chapter          = 'Cap. 241',
    v.chapterEdition   = '2023 Revised Edition',
    v.formerChapter    = 'Cap. 232 (2000 Revised Edition)',
    v.longTitle        = 'An Act to provide for and regulate the survey of lands.',
    v.status           = 'InForce',
    v.sourceUrl        = 'https://ulii.org/en/akn/ug/act/ord/1939/12/eng@2023-12-31',
    v.sourceVersion    = '2023-12-31';

// "[Amended by Law Revision (Miscellaneous Amendments) Act, 2023 (Act 17 of 2023) on 28 July 2023]"
MATCH (a:Legislation {id: 'law-revision-misc-amendments-act-2023'}), (v:Legislation {id: 'survey-act'})
MERGE (a)-[x:AMENDS]->(v)
SET x.effectiveDate = date('2023-07-28');

// ---------------------------------------------------------------------------
// Physical Planning Act, 2010 — facts from page 1 and the heading of the Act (page 5).
// The heading says "the version of this document as it was at 31 December 2023 to 15 August 2024".
// Page 1 notes outstanding amendments (Act 29 of 2024); they are after 31 December 2023, so not included.
// ---------------------------------------------------------------------------
MERGE (pp:Legislation {id: 'physical-planning-act'})
SET pp.title            = 'Physical Planning Act, 2010',
    pp.type             = 'Act',
    pp.actNumber        = 'Act 8 of 2010',
    pp.yearEnacted      = 2010,
    pp.commencementDate = date('2011-04-29'),   // "Commenced on 29 April 2011 by Physical Planning Act (Commencement) Instrument, 2011"
    pp.chapter          = 'Cap. 142',
    pp.chapterEdition   = '2023 Revised Edition',
    pp.longTitle        = 'An Act to provide for the establishment of the National Physical Planning Board; to provide for the composition, functions and procedure of the Board; to provide for the establishment of district and urban physical planning committees; to provide for the making and approval of physical development plans and for applications for development permission and for related matters.',
    pp.status           = 'InForce',
    pp.sourceUrl        = 'https://ulii.org/en/akn/ug/act/2010/8/eng@2023-12-31',
    pp.sourceVersion    = '2023-12-31';

// Amending Act — from the amendment note at the start of the Physical Planning Act.
// "[Amended by Physical Planning (Amendment) Act, 2020 (Act 2 of 2020) on 10 January 2020]"
MERGE (a:Legislation {id: 'physical-planning-amendment-act-2020'})
SET a.title         = 'Physical Planning (Amendment) Act, 2020',
    a.type          = 'AmendmentAct',
    a.actNumber     = 'Act 2 of 2020',
    a.yearEnacted   = 2020,
    a.sourceUrl     = 'https://ulii.org/en/akn/ug/act/2010/8/eng@2023-12-31',
    a.sourceVersion = '2023-12-31'
WITH a
MATCH (pp:Legislation {id: 'physical-planning-act'})
MERGE (a)-[x:AMENDS]->(pp)
SET x.effectiveDate = date('2020-01-10');
