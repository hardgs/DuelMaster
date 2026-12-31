// GENERATED from 21362970.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21362970, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Once per turn, you can discard 1 card to Special Summon 1 \"Moja\" from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["moja"],
        },
      });
    },
  });
}, { name: "Beast Striker" });
