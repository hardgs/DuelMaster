// GENERATED from 49202162.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(49202162, (c) => {
  c.continuous({
    stat: {
      atk: 1500,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 1500 ATK.",
  });
  c.ignition({
    range: ["monster"],
    description: "This card can make a second attack during the Battle Phase of your next turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "attack_twice",
        dur: "permanent",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            where: "field",
            who: "both",
            kind: "any",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Black Luster Soldier - Soldier of Chaos" });
