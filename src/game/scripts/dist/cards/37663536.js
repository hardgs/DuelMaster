// GENERATED from 37663536.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37663536, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Ultimate Ancient Gear Golem\" from your Extra Deck, ignoring its Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["ultimate ancient gear golem"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ancient Gear Megaton Golem" });
