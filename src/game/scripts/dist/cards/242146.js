// GENERATED from 242146.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(242146, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "attack_declared",
    description: "If the equipped monster attacks a face-down Defense Position monster, it gains 1500 ATK during damage calculation only.",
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
        atk: 1500,
        dur: "end_turn",
      });
    },
  });
}, { name: "Ballista of Rampart Smashing" });
