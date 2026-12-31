// GENERATED from 69846323.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69846323, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can Tribute 1 Fish, Sea Serpent, or Aqua-Type monster; this card gains 600 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 600,
        dur: "end_turn",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
    props: ["piercing"],
  });
}, { name: "Piercing Moray" });
