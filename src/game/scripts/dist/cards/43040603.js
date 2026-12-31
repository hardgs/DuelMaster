// GENERATED from 43040603.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(43040603, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Tribute 1 monster; excavate cards from the top of your Deck until you excavate a monster that can be Normal Summoned/Set. Special Summon it, also send the other excavated cards to the GY.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Monster Gate" });
