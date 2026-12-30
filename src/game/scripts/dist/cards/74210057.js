// GENERATED from 74210057.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74210057, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate that attack, then Special Summon 1 Cyberse Normal Monster from your hand, Deck, or GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Texchanger" });
