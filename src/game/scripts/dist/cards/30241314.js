// GENERATED from 30241314.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30241314, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "When this card resolves: You can Special Summon 1 \"Helios - The Primordial Sun\" from your hand or Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["helios - the primordial sun"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Macro Cosmos" });
