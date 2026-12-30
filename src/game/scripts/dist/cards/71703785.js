// GENERATED from 71703785.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(71703785, (c) => {
  c.trigger({
    range: ["monster"],
    description: "You can reveal this card;",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "drawn",
        who: "me",
      }) : $0);
    },
    event: "drawn",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "revealSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Dark Magician\" from your hand, Deck, or Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            attribute: "DARK",
            names: ["dark magician"],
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
}, { name: "Palladium Oracle Mahad" });
