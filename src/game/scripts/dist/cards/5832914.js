// GENERATED from 5832914.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5832914, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "summoned",
    mandatory: true,
    description: "When your opponent Summons a monster(s) while you control a Toon monster: Shuffle that monster(s) into the Deck.",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Toon Briefcase" });
