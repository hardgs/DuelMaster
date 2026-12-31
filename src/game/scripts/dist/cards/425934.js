// GENERATED from 425934.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(425934, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "As long as this card remains face-up on your side of the field, neither player can activate an effect by discarding from his/her hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "both",
        dur: "end_turn",
      });
    },
  });
}, { name: "Goblin of Greed" });
