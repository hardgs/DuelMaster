// GENERATED from 48636108.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48636108, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "(This card is always treated as a \"F.A.\" card.)\nAfter damage calculation, if your \"U.A.\" or \"F.A.\" monster destroyed an opponent's monster by battle, OR when your \"U.A.\" or \"F.A.\" monster inflicts battle damage to your opponent: Special Summon any number of \"U.A.\" and/or \"F.A.\" monsters with differe",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "U.A. Man of the Match" });
