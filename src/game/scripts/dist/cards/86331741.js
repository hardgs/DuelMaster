// GENERATED from 86331741.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(86331741, (c) => {
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can detach 1 material from this card, then target 1 Xyz Monster in your GY, except \"Gagagaga Magician\"; Special Summon it, but negate its effects.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["gagagaga magician"],
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["During your Main Phase: You can detach 2 materials from this card, then target 1"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "negated_effects",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Gagagaga Magician" });
