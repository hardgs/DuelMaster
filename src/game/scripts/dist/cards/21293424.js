// GENERATED from 21293424.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(21293424, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "xyz_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Xyz Summoned: You can apply these effects, in sequence, based on the materials used.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["\"Gunkan Suship Shari\": Draw 1 card.", "\"Gunkan Suship Shirauo\": Add 1 \"Gunkan\" Spell/Trap from your Deck to your hand. "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["gunkan"],
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Gunkan Suship Shirauo-class Carrier" });
