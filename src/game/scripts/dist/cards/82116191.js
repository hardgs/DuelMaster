// GENERATED from 82116191.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82116191, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains 200 ATK each time a Plant-Type monster is sent from the field to the Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 200,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Gigantic Cephalotus" });
