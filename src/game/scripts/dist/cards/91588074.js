// GENERATED from 91588074.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(91588074, (c) => {
  c.trigger({
    range: ["monster"],
    description: "Shuffle all cards into the Deck, except this card, from each player's hand, field, Graveyard, and face-up Pendulum Monsters from the Extra Deck.",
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
        op: "toDeck",
        sel: {
          t: "search",
          who: "both",
          where: "extra",
          filter: {
            where: "extra",
            who: "both",
            kind: "monster",
            faceUp: true,
            exclude: "this card",
            typeInc: "Pendulum",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Tierra, Source of Destruction" });
