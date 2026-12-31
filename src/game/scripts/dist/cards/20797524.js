// GENERATED from 20797524.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(20797524, (c) => {
  c.trigger({
    range: ["grave", "hand"],
    speed: 1,
    event: "battle_destroyed",
    description: "When this card is destroyed by battle and sent to the Graveyard, you can Special Summon 1 \"Bicular\" from your hand or Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["bicular"],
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
}, { name: "Tricular" });
