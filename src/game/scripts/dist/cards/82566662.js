// GENERATED from 82566662.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82566662, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card gains effects based on the card types (Fusion/Synchro/Xyz) of materials used for its Link Summon.\n● Fusion: Your opponent cannot activate monster effects during the Battle Phase.\n● Synchro: Your opponent cannot activate Spell/Trap Cards and effects during your Main Phase.\n● Xyz: Your oppon",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "monster",
        dur: "end_turn",
      });
    },
  });
}, { name: "Taotie Dragon" });
