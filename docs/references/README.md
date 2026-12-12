# Historic preservation references

Background sources on Orleans and Cape Cod history from the Massachusetts
Historical Commission (MHC). They are reference material for the project and
are not crawled by the sync worker.

Run `scripts/fetch-references.sh` from the repo root to download the PDFs
into [`mhc/`](mhc/). It skips files that are already there.

The MHC site (sec.state.ma.us) uses Imperva bot protection, so scripted
downloads are often blocked. When that happens the script lists each URL and
where to save it. Download those files in a browser, put them at the paths
shown, and run the script again to confirm.

## MHC survey reports (in `mhc/`)

| File                          | Title                                                                                                       | Date                        | Source                                                                                                       |
| ----------------------------- | ----------------------------------------------------------------------------------------------------------- | --------------------------- | ------------------------------------------------------------------------------------------------------------ |
| `mhc/cape-and-islands.pdf`    | _Historic and Archaeological Resources of Cape Cod and the Islands: A Framework for Preservation Decisions_ | Aug 1986 (PDF reprint 2007) | <https://www.sec.state.ma.us/divisions/mhc/preservation/survey/regional-reports/archives/capeandislands.pdf> |
| `mhc/orleans-town-report.pdf` | _MHC Reconnaissance Survey Town Report: Orleans_                                                            | 1984                        | <https://www.sec.state.ma.us/divisions/mhc/preservation/survey/town-reports/archives/orl.pdf>                |

The regional report was written by the MHC State Survey Team under survey
director James W. Bradley. The town report covers Orleans in more detail, with
its topography, historic overview, notable buildings and threats as of 1984.

**There is no updated edition.** MHC notes that these reports are more than
two decades old and have not been revised. The 2007 PDF is a reprint of the
1986 text with a new foreword.

## Newer sources

These are the living successors to the survey. They are databases and web
pages, so they are linked here rather than copied.

- **MACRIS**, the Massachusetts Cultural Resource Information System, holds
  MHC's inventory forms for individual historic properties. Towns keep adding
  to it. Use the map view to find Orleans properties: <https://mhc-macris.net/>
- **Cape Cod Commission historic preservation projects and publications**,
  including _Cape Cod's Historic Buildings: By the Numbers_, the study of
  historic structures in flood hazard areas, and the 2003 Cape Cod map of
  historic resources:
  <https://capecodcommission.org/our-work/historic-preservation-projects-and-publications>
- **MHC regional report index**, with the other four regional reports
  (Boston Area, Southeast, Central, Connecticut Valley):
  <https://www.sec.state.ma.us/divisions/mhc/preservation/survey/regional-reports.htm>

No Heritage Landscape Inventory report from the state Department of
Conservation and Recreation has been found for Orleans. Neighboring towns
such as Brewster, Chatham and Eastham have one on mass.gov.

## Local area notes

- [`south-orleans/`](south-orleans/): Quanset Road, Portanimicut Road and
  Arey's Pond. The Potanumicut reservation, archaeological sites, place names
  and local history, conservation land, ponds and Pleasant Bay, with sources.
- [`maps/`](maps/): historic maps, starting with the 1880 Walker atlas plate
  of Orleans.
