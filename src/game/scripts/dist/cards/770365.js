// GENERATED from 770365.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op, kit_pay } from '../kit.js';

export default defineCard(770365, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "xyz material attached to a monster you control",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "xyz material attached to a monster you control",
        }));
      },
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 300 ATK for each Xyz Material attached to a monster you control.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 Xyz Material from this card;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "shuffle",
      });
    },
  });
}, { name: "Empress of Prophecy" });
