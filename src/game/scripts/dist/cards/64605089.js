// GENERATED from 64605089.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64605089, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand, then if this card's DEF is higher than the attacking monster's ATK",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Swordsman of Revealing Light" });
