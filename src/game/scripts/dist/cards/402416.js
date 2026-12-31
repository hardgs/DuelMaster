// GENERATED from 402416.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(402416, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "One Level 10 or higher monster on the field with \"Exodia\" in its original name gains these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["You can pay half your LP; destroy as many cards in the Spell & Trap Zones as pos", "If this card attacks a Defense Position monster, inflict piercing battle damage "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Obliterate!!! Blaze" });
