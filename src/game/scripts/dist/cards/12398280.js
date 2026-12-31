// GENERATED from 12398280.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(12398280, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All Fairy-Type monsters you control gain 400 ATK and DEF.",
    stat: {
      atk: 400,
      def: 400,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Fairy",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Freya, Spirit of Victory" });
