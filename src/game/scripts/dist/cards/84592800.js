// GENERATED from 84592800.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84592800, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "● While in Attack Position: This card gains 800 ATK for each Equip Card equipped to it. \n● While in Defense Position: This card gains 800 DEF for each Equip Card equipped to it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 800,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        dur: "end_turn",
        def: 800,
      });
    },
  });
}, { name: "Morphtronic Videon" });
