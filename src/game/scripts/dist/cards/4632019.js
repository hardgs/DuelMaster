// GENERATED from 4632019.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4632019, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card on the field can be treated as a Level 8 monster when used for a Synchro Summon. A Synchro Monster that used this card as material gains this effect based on its original Level.\n● 8 or lower: Gains 800 ATK/DEF.\n● 9 or higher: If this card attacks a Defense Position monster, inflict piercin",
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
    },
  });
}, { name: "Yamatako Orochi" });
