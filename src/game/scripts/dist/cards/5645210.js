// GENERATED from 5645210.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(5645210, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All non-Fairy monsters lose 500 ATK/DEF.",
    stat: {
      atk: -500,
      def: -500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Fairy",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Splendid Venus" });
