// GENERATED from 81231742.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(81231742, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Sorcerous Spell Wall",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All monsters you control gain 300 ATK during your turn only. All monsters you control gain 300 DEF during your opponent's turn only.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Sorcerous Spell Wall" });
