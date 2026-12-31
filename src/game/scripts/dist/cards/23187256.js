// GENERATED from 23187256.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23187256, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can Special Summon Rank 9 or lower \"Number\" monsters with 3000 or less ATK that have different Ranks from each other from your Extra Deck, up to the number of materials with different names attached to this card, but their effects are negated, then detach 1 material from this card",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["number"],
            kind: "monster",
            atkMax: 3000,
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "While you control another \"Number\" Xyz Monster, this card cannot be destroyed by battle or card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
  });
}, { name: "Number 93: Utopia Kaiser" });
