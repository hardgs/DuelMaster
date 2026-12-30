// GENERATED from 6337436.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6337436, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Inflict 400 damage to your opponent each time you activate a Normal Spell Card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 400,
        who: "opponent",
      });
    },
  });
}, { name: "Rapid-Fire Magician" });
