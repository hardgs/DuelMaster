// GENERATED from 68462976.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(68462976, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If only you control a Spellcaster monster, your opponent cannot activate Spell Cards. If you control no Spellcaster monsters, you cannot activate Spell Cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "spell",
        dur: "end_turn",
      });
    },
  });
}, { name: "Secret Village of the Spellcasters" });
