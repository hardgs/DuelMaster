// GENERATED from 7236721.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(7236721, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Your opponent cannot target \"Scareclaw\" Link Monsters or \"Visas Starfrost\" you control with card effects, also they cannot be destroyed by your opponent's card effects. Banish any monster destroyed by battle with a \"Scareclaw\" Link Monster or \"Visas Starfrost\" you control. You can banish 1 \"Scarecla",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: ["grave", "banished"],
        who: "opponent",
        filter: {
          names: ["scareclaw", "visas starfrost"],
          kind: "monster",
          isLink: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Scareclaw Defanging" });
