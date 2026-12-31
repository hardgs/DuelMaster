// GENERATED from 97452817.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(97452817, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When this card is Summoned, toss a coin: ● Heads: During your Standby Phase, you can Special Summon 1 \"Moon Token\" (Fairy-Type/LIGHT/Level 1/ATK 0/DEF 0).",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Tails: During each of your End Phases, select 1 monster you control and give con"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "control",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          who: "opponent",
        });
      }
    },
  });
}, { name: "Arcana Force XVIII - The Moon" });
