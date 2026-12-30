// GENERATED from 13955608.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13955608, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon this card in Defense Position as an Effect Monster (Machine/EARTH/Level 4/ATK 0/DEF 2000).",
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
}, { name: "Stronghold the Moving Fortress" });
