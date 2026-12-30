// GENERATED from 27157727.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27157727, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon this card as an Effect Monster (Machine/EARTH/Level 4/ATK 0/DEF 2000) with the following effects (this card is also still a Trap).",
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
  c.activate({
    description: "You can destroy that monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Stronghold the Hidden Fortress" });
