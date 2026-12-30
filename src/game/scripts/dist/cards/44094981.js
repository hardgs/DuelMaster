// GENERATED from 44094981.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(44094981, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can Special Summon 1 \"Earthbound\" monster from your GY in Defense Position, except \"Earthbound Servant Geo Gryphon\", also you cannot Special Summon from the Extra Deck for the rest of this turn, except Fusion or Synchro Monsters.",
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
            pos: "defense",
            names: ["earthbound"],
            exclude: "earthbound servant geo gryphon",
            isSynchro: true,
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
  c.trigger({
    range: ["grave"],
    description: "You can destroy 1 card on the field",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["destroyed", "battle_destroyed"],
      }) : $0);
    },
    event: ["destroyed", "battle_destroyed"],
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "destroyFrom",
        n: 1,
        from: "field",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Earthbound Servant Geo Gryphon" });
