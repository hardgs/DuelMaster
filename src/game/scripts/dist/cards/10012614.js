// GENERATED from 10012614.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(10012614, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Banner of Courage",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All monsters you control gain 200 ATK during your Battle Phase only.",
    stat: {
      atk: 200,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Banner of Courage" });
