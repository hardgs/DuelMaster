// GENERATED from 69599136.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69599136, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "summoned",
    mandatory: true,
    description: "When your opponent Summons a monster(s): Change that monster(s) to face-down Defense Position. Monsters changed to face-down Defense Position by this effect cannot change their battle positions.",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "facedown",
      });
    },
  });
}, { name: "Floodgate Trap Hole" });
