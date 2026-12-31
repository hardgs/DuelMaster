// GENERATED from 48453776.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48453776, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can pay 1000 Life Points to send all cards on the field and in both players' hands to the Graveyard, then you draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Sky Scourge Norleras" });
