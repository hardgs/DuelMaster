// GENERATED from 95403418.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(95403418, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If you control more monsters than your opponent does, destroy this card.",
    condition: (g) => {
      return (len(g.monsters(g.player)) > len(g.monsters(g.opponent)));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Starduston" });
