// GENERATED from 51355346.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(51355346, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can Tribute up to 2 Pyro-Type monsters; this card gains 1000 ATK for each.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          race: "Pyro",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 1000,
        dur: "end_turn",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props: ["piercing"],
  });
  c.ignition({
    range: ["monster"],
    description: "During the End Phase: Destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Gaia Soul the Combustible Collective" });
