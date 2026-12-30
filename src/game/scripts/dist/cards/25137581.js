// GENERATED from 25137581.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25137581, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand in face-down Defense Position, and if you do, during the End Phase of this turn",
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
}, { name: "Sneaky \"C\"" });
