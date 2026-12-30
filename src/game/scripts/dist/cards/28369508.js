// GENERATED from 28369508.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(28369508, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can add 1 \"Subterror\" monster from your Deck to your hand.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["destroyed"],
      });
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
            names: ["subterror"],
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
  c.activate({
    description: "You can banish this card from your Graveyard",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
        from: "grave",
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          names: ["subterror"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "facedown",
      });
    },
  });
}, { name: "Subterror Behemoth Burrowing" });
