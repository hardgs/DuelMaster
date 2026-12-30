// GENERATED from 99916754.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(99916754, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can negate the activation of a Spell/Trap Card, and destroy it, by removing from play 1 card from your Graveyard, then sending the top card of your Deck to the Graveyard.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfOnField",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Naturia Exterio" });
