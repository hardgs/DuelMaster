// GENERATED from 32491822.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32491822, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card destroys an opponent's monster by battle and sends it to the Graveyard: Inflict 1000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Hamon, Lord of Striking Thunder" });
