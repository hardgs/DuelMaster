// GENERATED from 53315891.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(53315891, (c) => {
  c.continuous({
    range: ["monster"],
    description: "(You do not use \"Polymerization\".) Unaffected by other cards' effects.",
    props: ["indestructible_effect"],
  });
  c.trigger({
    range: ["grave", "hand"],
    speed: 1,
    event: "battle_destroyed",
    description: "When this card is destroyed by battle: You can Special Summon 3 \"Legendary Knight\" monsters from your hand, Deck, and/or Graveyard, ignoring their Summoning conditions.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["legendary knight"],
            kind: "monster",
          },
          n: {
            min: 3,
            max: 3,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Timaeus the Knight of Destiny" });
