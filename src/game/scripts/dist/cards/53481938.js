// GENERATED from 53481938.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(53481938, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card from your hand, also you cannot Special Summon from the Extra Deck for the rest of this turn, except DARK monsters.",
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
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can destroy this card, then Special Summon up to 1 \"Rokket\" monster each from your hand, Deck, GY, and/or banishment, except \"Rokket Barrage\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Rokket Barrage" });
