// GENERATED from 71108540.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(71108540, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand or GY, and if \"Invincible Demise Lord\" was destroyed by battle this turn, this card's original ATK becomes 3000, also it cannot be destroyed by card effects.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
}, { name: "Invincible Demise Lord" });
