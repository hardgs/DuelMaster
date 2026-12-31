// GENERATED from 66247039.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66247039, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If your opponent controls 5 or more face-up cards, this card's activation and effect cannot be negated, also you can activate this card the turn it was Set. At any of the following timings: Negate the effects of as many face-up cards your opponent controls as possible, and if you do, destroy them, a",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When the monster your opponent controls with the highest ATK (even if tied) decl", "When your opponent activates a monster effect that would destroy a card(s) on th", "When your opponent activates a monster effect in the hand or field during your t"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Mind Mirror Force" });
