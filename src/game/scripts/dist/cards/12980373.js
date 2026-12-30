// GENERATED from 12980373.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(12980373, (c) => {
  c.trigger({
    range: ["grave"],
    description: "Shuffle this card into your Deck.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["destroyed", "battle_destroyed"],
      }) : $0);
    },
    mandatory: true,
    event: ["destroyed", "battle_destroyed"],
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "self",
        },
        pos: "shuffle",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Madolche\" monster from your hand.",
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
            names: ["madolche"],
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
}, { name: "Madolche Mewfeuille" });
