// GENERATED from 11743119.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11743119, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can take control of up to 1 Union Monster that is currently a monster on your opponent's side of the field, and equip it to this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        who: "me",
      });
    },
  });
}, { name: "Union Rider" });
