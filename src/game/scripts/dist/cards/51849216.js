// GENERATED from 51849216.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51849216, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a Spell/Trap Card while you control a \"Dragunity\" Synchro Monster: Negate the activation, and if you do, banish that card, then if you control a Level 10 \"Dragunity\" monster, you can have 1 \"Dragunity\" monster you control gain 100 ATK for each face-up card that is curren",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["dragunity"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        atk: 100,
        dur: "end_turn",
      });
    },
  });
}, { name: "Dragunity Oubliette" });
