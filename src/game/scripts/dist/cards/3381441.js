// GENERATED from 3381441.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(3381441, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All \"Gravekeeper's\" monsters on the field gain 200 ATK/DEF.",
    stat: {
      atk: 200,
      def: 200,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["gravekeeper's"],
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Gravekeeper's Priestess" });
