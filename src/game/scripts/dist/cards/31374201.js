// GENERATED from 31374201.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(31374201, (c) => {
  c.quick({
    range: ["monster"],
    description: "You can Special Summon 1 \"Plunder Patroll\" monster from your Extra Deck with the same Attribute as a monster your opponent controls or is in their GY",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["plunder patroll"],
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
  c.trigger({
    range: ["grave"],
    description: "Special Summon 1 \"Plunder Patroll\" monster from your Deck, except \"Whitebeard, the Plunder Patroll Helm\", also you cannot Special Summon monsters for the rest of this turn, except \"Plunder Patroll\" monsters.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "equipped")) ? kit_check_cond(g, {
        t: "event",
        event: "sent_to_grave",
      }) : $0);
    },
    event: "sent_to_grave",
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
            names: ["plunder patroll"],
            exclude: "whitebeard, the plunder patroll helm",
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
}, { name: "Whitebeard, the Plunder Patroll Helm" });
