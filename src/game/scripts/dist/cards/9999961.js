// GENERATED from 9999961.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(9999961, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Beast Rage",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All monsters you control gain 200 ATK for each of your removed from play Beast-Type and Winged Beast-Type monsters.",
    stat: {
      atk: 200,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Winged Beast",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Beast Rage" });
