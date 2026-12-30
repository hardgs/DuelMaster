// GENERATED from 35998832.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(35998832, (c) => {
  c.trigger({
    range: ["monster"],
    description: "your opponent draws 1 card, and if they do, you add 1 \"Ogdoadic\" monster from your Deck to your hand, except \"Zohah, the Ogdoadic Boundless\", then, each player sends 1 card from their hand to the GY.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["special_summoned"],
      }) : $0);
    },
    event: "special_summoned",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "You can send 1 card from your hand to the GY;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfLocation",
        where: "grave",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Zohah, the Ogdoadic Boundless" });
