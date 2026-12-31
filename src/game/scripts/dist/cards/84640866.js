// GENERATED from 84640866.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84640866, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 2,
    event: "special_summoned",
    mandatory: true,
    description: "When your opponent Special Summons a monster(s) from the Main Deck or GY: Banish it face-down.",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        faceDown: true,
      });
    },
  });
}, { name: "Network Trap Hole" });
