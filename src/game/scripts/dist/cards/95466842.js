// GENERATED from 95466842.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(95466842, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All WATER monsters you control gain 300 ATK.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        attribute: "WATER",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Mermail Abysslung" });
