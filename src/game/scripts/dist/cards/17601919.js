// GENERATED from 17601919.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(17601919, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All monsters your opponent controls lose 100 ATK and DEF for each Pumpkin Counter on this card.",
    stat: {
      atk: -100,
      def: -100,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Pumprincess the Princess of Ghosts" });
