// GENERATED from 50400231.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50400231, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by battle with a Level 7 or lower monster.",
    props: ["indestructible_battle"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your End Phases: This card gains 1000 ATK.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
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
        atk: 1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "Satellite Cannon" });
