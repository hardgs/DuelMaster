// GENERATED from 38148100.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_target } from '../kit.js';

export default defineCard(38148100, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While your LP is higher than your opponent's, all Plant-Type monsters you control gain 500 ATK and DEF.",
    stat: {
      atk: 500,
      def: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        race: "Plant",
        kind: "monster",
      }, t, g));
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if you gain LP: Target 1 face-up card your opponent controls; that face-up card has its effects negated until the end of this turn.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "opponent",
        filter: {
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Aromaseraphy Rosemary" });
