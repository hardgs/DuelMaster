// GENERATED from 7030340.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7030340, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Remove from play all \"Morphtronic\" monsters from your Graveyard. Target face-up Machine-Type monster you control gains 200 ATK for each card removed, until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            race: "Machine",
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        atk: 200,
        dur: "end_turn",
      });
    },
  });
}, { name: "Factory of 100 Machines" });
