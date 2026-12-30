// GENERATED from 64998567.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(64998567, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can add 1 \"Diabell\" Spell/Trap from your Deck to your hand, except \"Curse of Diabell\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            names: ["diabell"],
          },
          n: {
            min: 2,
            max: 99,
            minOnly: true,
          },
        }, {
          t: "event",
          event: ["sent_to_grave"],
        }],
      });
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
            names: ["diabell"],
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
}, { name: "Curse of Diabell" });
