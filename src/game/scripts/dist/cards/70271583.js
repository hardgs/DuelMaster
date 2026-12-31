// GENERATED from 70271583.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70271583, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When you take Battle Damage from a battle involving this card, all face-up \"Karakuri\" monsters you control gain 800 ATK and DEF until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["karakuri"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 800,
        dur: "end_turn",
      });
    },
  });
}, { name: "Karakuri Watchdog mdl 313 \"Saizan\"" });
