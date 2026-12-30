// GENERATED from 39648965.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(39648965, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (100 * kit_count_per(g, {
          text: "\"meklord\" monster on the field, except this card",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "\"meklord\" monster on the field, except this card",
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
    description: "This card gains 100 ATK for each \"Meklord\" monster on the field, except this card.",
  });
  c.ignition({
    range: ["monster"],
    description: "inflict piercing battle damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "piercing",
        dur: "permanent",
      });
    },
  });
}, { name: "Meklord Army of Wisel" });
