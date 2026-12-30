// GENERATED from 24092792.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(24092792, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon it, then if you control a Synchro Monster",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "opponent",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          exclude: "to attack that monster",
        },
        n: {
          min: 1,
          max: 1,
        },
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["elfnote"],
        },
      });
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
  c.activate({
    description: "you can negate the effects of 1 face-up card your opponent controls until the end of this turn.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Elfnotes: Rhapsodia of Madness" });
