// GENERATED from 1050186.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(1050186, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Summoned: You can send 1 \"tellarknight\" card from your Deck to the Graveyard, except \"Satellarknight Unukalhai\".",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["tellarknight"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Satellarknight Unukalhai" });
