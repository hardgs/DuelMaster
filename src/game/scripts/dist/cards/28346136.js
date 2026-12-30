// GENERATED from 28346136.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28346136, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon that monster from your Extra Deck, by using this card you control as material.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Galaxy-Eyes Cipher X Dragon" });
