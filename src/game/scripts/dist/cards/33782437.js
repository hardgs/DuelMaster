// GENERATED from 33782437.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33782437, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each player draws 1 card, and neither player takes damage until the end of the opponent's next turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "both",
      });
    },
  });
}, { name: "One Day of Peace" });
