// GENERATED from 1855932.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(1855932, (c) => {
  c.trigger({
    range: ["monster"],
    description: "Send the top 5 cards of your Deck to the Graveyard (or your entire Deck, if less than 5), also this card gains 100 ATK for each \"Bujin\" card sent to the Graveyard by this effect.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["special_summoned"],
      }) : $0);
    },
    mandatory: true,
    event: "special_summoned",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 5,
        who: "me",
      });
    },
  });
}, { name: "Bujintei Kagutsuchi" });
