// GENERATED from 26669055.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26669055, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card destroys an opponent's monster by battle, your opponent cannot activate Spell Cards during the next turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "spell",
        dur: "end_turn",
      });
    },
  });
}, { name: "Sage of Silence" });
