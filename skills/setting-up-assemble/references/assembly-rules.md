# Assembly component rules

Each component of an assembly uses one rule to work out its quantity per assembly unit.

| Rule | Meaning | Metric example | Imperial example |
|---|---|---|---|
| Direct | Fixed number per assembly unit | 2 fixings per m2: "direct 2" | 2 fixings per SF: "direct 2" |
| Coverage | One item covers an area or length | 2.88 m2 board: "coverage 2.88" | 4x8 sheet: "coverage 32" |
| Spacing | Items set out on centres | studs at "400mm" | studs at "16in" |
| Factor | Multiple of the assembly quantity | "1.1" adds 10% for laps or waste | same |

A bare spacing number means mm on metric accounts and inches on imperial.

Example stud partition, per m2 or SF: studs at 400 mm / 16 in centres (spacing), board both sides (coverage, twice, or one component with factor 2), screws (direct), carpenter labour (direct, hours per unit).

Check with `explain_assembly_price`. If a price looks wrong, look for archived or missing items in the breakdown.
