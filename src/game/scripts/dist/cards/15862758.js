// GENERATED from 15862758.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(15862758, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    mandatory: true,
    description: "If this card is Special Summoned by the effect of \"Number C1000: Numerounius\", it gains 100,000 ATK/DEF during your opponent's turn only, also apply the following effects from the start of the next turn after this card was Special Summoned.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Monsters your opponent controls must attack this card, if able.", "At the end of your opponent's turn, if this card did not battle, you win the Due"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "negateAttack",
        });
      }
    },
  });
}, { name: "Number iC1000: Numerounius Numerounia" });
