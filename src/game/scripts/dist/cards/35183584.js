// GENERATED from 35183584.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(35183584, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All monsters your opponent controls lose 500 ATK/DEF for each Dragon monster you control.",
    stat: {
      atk: -500,
      def: -500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        race: "Dragon",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "World Legacy Guardragon Mardark" });
