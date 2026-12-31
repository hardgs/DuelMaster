// GENERATED from 59805313.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(59805313, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is sent to the GY: You can activate 1 of these effects (but you can only use each effect of \"Volcanic Rimfire\" once per turn); ● Banish this card from your GY, and if you do, send 1 \"Volcanic\" monster from your Deck to the GY, except \"Volcanic Rimfire\".",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Banish 1 \"Blaze Accelerator\" card from your face-up field or GY, and if you do, "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "me",
            where: "grave",
            filter: {
              names: ["blaze accelerator"],
              faceUp: true,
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
}, { name: "Volcanic Rimfire" });
