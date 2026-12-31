// GENERATED from 22200403.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22200403, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card gains effects based on the total number of cards in both players' Pendulum Zones.\n● 1 or more: This card gains 800 ATK and DEF.\n● 2 or more: At the start of the Damage Step, if this card battles a Pendulum Summoned monster: Destroy that monster.\n● 3 or more: Monsters your opponent controls",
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
        op: "destroy",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Hypnosister" });
