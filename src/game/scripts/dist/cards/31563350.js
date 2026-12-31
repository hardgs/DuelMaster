// GENERATED from 31563350.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31563350, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Once per turn: You can detach 1 Xyz Material from this card; equip 1 Warrior-Type monster from your hand to this card. This card gains ATK equal to the combined ATK of the monsters equipped to it by this effect.",
    operation: async (g) => {
      await kit_op(g, {
        op: "statPer",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        source: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
        },
        key: "atk",
        dur: "end_turn",
      });
    },
  });
}, { name: "Zubaba General" });
