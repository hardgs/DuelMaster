// GENERATED from 49407319.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49407319, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card in its owner's possession is destroyed by an opponent's attack or card effect: Take 2000 damage, then inflict 2000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If a monster in this card's adjacent zone is destroyed by your opponent's attack or card effect: Destroy this card, and if you do, take 2000 damage, then inflict 2000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "opponent",
      });
    },
  });
}, { name: "Star Mine" });
