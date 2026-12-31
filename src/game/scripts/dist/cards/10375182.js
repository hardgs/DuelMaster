// GENERATED from 10375182.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(10375182, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All Warrior monsters you control gain 400 ATK.",
    stat: {
      atk: 400,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Warrior",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Command Knight" });
