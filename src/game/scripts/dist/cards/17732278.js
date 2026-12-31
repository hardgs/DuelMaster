// GENERATED from 17732278.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17732278, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks or is attacked: Your opponent draws 1 card and shows it, then, based on its type apply this effect.\n● Monster: End the Battle Phase of this turn.\n● Spell: If this card is attacking, you can change it to a direct attack instead.\n● Trap: Change this card to Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "opponent",
      });
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Neo-Spacian Glow Moss" });
