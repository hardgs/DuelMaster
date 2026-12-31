// GENERATED from 917796.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(917796, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Gagagatag",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Gagaga\" monsters you currently control gain 500 ATK for each \"Gagaga\" monster you currently control, until your next Standby Phase.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["gagaga"],
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Gagagatag" });
