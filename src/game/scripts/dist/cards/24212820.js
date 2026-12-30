// GENERATED from 24212820.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(24212820, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon this card in Defense Position as an Effect Monster (Warrior/DARK/Level 4/ATK 300/DEF 600), but banish it when it leaves the field.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
}, { name: "The Phantom Knights of Dark Gauntlets" });
