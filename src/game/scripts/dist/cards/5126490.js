// GENERATED from 5126490.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5126490, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
  });
  c.ignition({
    range: ["monster"],
    description: "At the end of the Damage Step, if this card battled an opponent's monster: Inflict damage to your opponent equal to the ATK of the monster it battled, and you gain Life Points equal to that monster's DEF.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damagePer",
        who: "opponent",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "def",
        mult: 1,
      });
    },
  });
}, { name: "Neos Wiseman" });
