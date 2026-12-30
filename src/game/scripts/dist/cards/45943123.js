// GENERATED from 45943123.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(45943123, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "inflict 400 damage to your opponent for each card in your hand, and if you do, that monster gains ATK equal to the damage inflicted, until the end of this turn.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          attribute: "WATER",
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 400,
        who: "opponent",
      });
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Torpedo Takedown" });
