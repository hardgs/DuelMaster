// GENERATED from 36378213.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36378213, (c) => {
  c.ignition({
    range: ["grave"],
    description: "When a \"roid\" monster is added from your Graveyard to your hand, you can Special Summon that monster.",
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
}, { name: "Ambulanceroid" });
