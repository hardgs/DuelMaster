// GENERATED from 84117021.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84117021, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate 1 of these effects. Your opponent takes no further damage this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["During this turn, no Summon of a Spellcaster-Type monster can be negated, and wh", "Target 1 Spellcaster-Type monster you control; if it attacks this turn, your opp"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "lock",
          who: "opponent",
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "lock",
          who: "opponent",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Spell Wall" });
