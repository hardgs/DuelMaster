// GENERATED from 51632798.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51632798, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Normal Summon/Set this card without Tributing, but its original ATK and DEF become halved.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "def",
        factor: 2,
        dur: "permanent",
      });
    },
  });
}, { name: "Fusilier Dragon, the Dual-Mode Beast" });
