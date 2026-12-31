// GENERATED from 72843899.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(72843899, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All \"Advanced Crystal Beast\" monsters you control gain 400 ATK/DEF, also monsters your opponent controls lose 400 ATK/DEF.",
    stat: {
      atk: 400,
      def: 400,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["advanced crystal beast"],
        race: "Beast",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Advanced Crystal Beast Topaz Tiger" });
