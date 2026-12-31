// GENERATED from 66736715.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66736715, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When you draw this card: You can reveal it; during your Main Phase this turn, you can conduct 1 Pendulum Summon of a monster(s) from your hand in addition to your Pendulum Summon.",
    operation: async (g) => {
      await kit_op(g, {
        op: "pendulumSummon",
      });
      await kit_op(g, {
        op: "pendulumSummon",
      });
    },
  });
}, { name: "Moissa Knight, the Comet General" });
