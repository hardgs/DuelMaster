// GENERATED from 16268841.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16268841, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When a monster is Tribute Summoned by Tributing this card: The owner of this card gains 2000 Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 2000,
        who: "me",
      });
    },
  });
}, { name: "Zolga" });
