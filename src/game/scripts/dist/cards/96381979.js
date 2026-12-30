// GENERATED from 96381979.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(96381979, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 material from this card;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
  c.trigger({
    range: ["grave"],
    description: "Special Summon 2 Level 4 or lower Beast-Warrior monsters with the same ATK from your Deck, in face-up Defense Position.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["sent_to_grave"],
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
            faceUp: true,
            pos: "defense",
            race: "Beast-Warrior",
            levelMax: 4,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Brotherhood of the Fire Fist - Tiger King" });
