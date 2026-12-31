// GENERATED from 72563071.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(72563071, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate only when your opponent activates a Trap Card. Discard 1 Spell/Trap Card to Special Summon 1 Level 6 DARK Machine-Type monster from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          race: "Machine",
          attribute: "DARK",
          kind: "spelltrap",
          level: 6,
        },
      });
    },
  });
}, { name: "Psychic Shockwave" });
