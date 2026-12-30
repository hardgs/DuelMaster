// GENERATED from 63487632.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63487632, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand or Graveyard by removing from play 1 face-up monster you control equipped with a \"Dragunity\" card(s).",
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
}, { name: "Dragunity Arma Leyvaten" });
