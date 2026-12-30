// GENERATED from 33665663.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(33665663, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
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
  c.continuous({
    stat: {
      atk: 300,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            kind: "monster",
            race: "Beast-Warrior",
          },
        },
      });
    },
    description: "(This applies even if this card leaves the field.) All Beast-Warrior-Type monsters you control gain 300 ATK.",
  });
}, { name: "Fire Formation - Kaiyo" });
