// GENERATED from 70329348.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(70329348, (c) => {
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
}, { name: "Fire Formation - Tenken" });
