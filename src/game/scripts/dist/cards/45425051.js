// GENERATED from 45425051.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(45425051, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While this card is in Defense Position, all Plant-Type monsters you control gain 500 ATK and DEF.",
    stat: {
      atk: 500,
      def: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Plant",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Fairy King Truesdale" });
