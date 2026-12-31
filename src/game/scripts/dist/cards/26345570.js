// GENERATED from 26345570.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(26345570, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Chronomaly Pyramid Eye Tablet",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Chronomaly\" monsters you control gain 800 ATK.",
    stat: {
      atk: 800,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["chronomaly"],
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Chronomaly Pyramid Eye Tablet" });
