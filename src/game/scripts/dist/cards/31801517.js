// GENERATED from 31801517.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31801517, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card during your 2nd Standby Phase after activation and double its ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Number 62: Galaxy-Eyes Prime Photon Dragon" });
