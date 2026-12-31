// GENERATED from 10000040.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10000040, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Cannot be Normal Summoned/Set. Must be Special Summoned (from your hand) by Tributing 3 monsters whose original names are \"Slifer the Sky Dragon\", \"Obelisk the Tormentor\", and \"The Winged Dragon of Ra\". This card's Special Summon cannot be negated. The player that Special Summons this card wins the ",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Holactie the Creator of Light" });
