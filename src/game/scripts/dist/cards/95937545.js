// GENERATED from 95937545.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95937545, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Allure Queen\" monster from your Deck or GY, and if you do, this card gains 1500 ATK until the end of the next turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["allure queen"],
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
}, { name: "Golden Allure Queen" });
