// GENERATED from 22751868.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22751868, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When this face-up card on the field is destroyed and sent to the Graveyard, you can select 1 Level 4 or higher \"Karakuri\" monster in your Graveyard, and Special Summon it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Karakuri Showdown Castle" });
