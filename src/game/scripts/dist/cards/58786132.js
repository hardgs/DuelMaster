// GENERATED from 58786132.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58786132, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card from your hand, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn.",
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
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_all"],
    description: "Your opponent cannot activate cards or effects in response to this effect's activation.",
  });
}, { name: "Lucius the Shadow Vassal" });
