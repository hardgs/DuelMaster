// GENERATED from 12213463.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(12213463, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "normal_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is Normal Summoned: You can Special Summon 1 \"Rose Dragon\" monster from your hand or GY, except \"White Rose Dragon\".",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If this card is sent to the GY as Synchro Material: You can send 1 Level 4 or hi"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "me",
            where: "deck",
            filter: {
              race: "Plant",
              kind: "monster",
              levelMin: 4,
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
}, { name: "White Rose Dragon" });
