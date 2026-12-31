// GENERATED from 41158734.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(41158734, (c) => {
  c.ignition({
    range: ["grave"],
    description: "When this card on the field is destroyed and sent to the Graveyard, you can select and Special Summon 1 \"Oracle of the Sun\" from your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["oracle of the sun"],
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
}, { name: "Apocatequil" });
