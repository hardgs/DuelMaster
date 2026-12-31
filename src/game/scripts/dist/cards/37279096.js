// GENERATED from 37279096.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37279096, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "(This card is always treated as an \"Artmage\", \"DoomZ\", and \"Elfnote\" card.)\nWhile you control a \"Power Patron\" Link Monster, you can activate the effects of monsters you control with \"Ars Magna\" in their original names, as Quick Effects. Once, while this card is face-up on the field, during your Mai",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["medius", "ars magna"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Ars Magna \"Citrinitas\"" });
