// GENERATED from 100465005.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(100465005, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 Machine \"Cyber\" monster from your Deck to your hand, except \"Cyber Thuban\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            race: "Machine",
            names: ["cyber"],
            exclude: "deck",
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
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_all"],
    description: "your opponent cannot activate cards or effects when you Special Summon a Level 10 LIGHT Machine monster(s) this turn.",
  });
}, { name: "Cyber Thuban" });
