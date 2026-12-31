// GENERATED from 30010480.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30010480, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If a monster(s) this card points to is destroyed by battle or card effect: You can make this card gain 400 ATK.",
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
        atk: 400,
        dur: "end_turn",
      });
    },
  });
}, { name: "Gouki Thunder Ogre" });
