// GENERATED from 44455560.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(44455560, (c) => {
  c.trigger({
    range: ["monster"],
    description: "You can destroy 1 other FIRE monster in your hand or face-up field",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["normal_summoned", "special_summoned"],
      }) : $0);
    },
    event: ["normal_summoned", "special_summoned"],
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "destroyFrom",
        n: 1,
        from: "hand",
        filter: {
          where: "hand",
          who: "me",
          kind: "monster",
          faceUp: true,
          attribute: "FIRE",
        },
      }) === false)) {
        return false;
      }
      return true;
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
            race: "Beast",
            attribute: "FIRE",
            names: ["fire king courtier ulcanix"],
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
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Fire King High Avatar Garunix\" from your Deck in Defense Position.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
            pos: "defense",
            attribute: "FIRE",
            names: ["fire king high avatar garunix"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Fire King Courtier Ulcanix" });
