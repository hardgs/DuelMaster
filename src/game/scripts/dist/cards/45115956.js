// GENERATED from 45115956.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(45115956, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your Main Phase: You can Special Summon 1 \"Ancient Warriors\" monster from your hand, and if you do, take damage equal to its Level x 100.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["ancient warriors"],
            kind: "monster",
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
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can send this face-up card from the Spell & Trap Zone to the GY, then target 1 \"Ancient Warriors\" monster on the field; change it to any Attribute, then, if you targeted an opponent's monster, you can take control of it.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          names: ["ancient warriors"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        who: "me",
      });
    },
  });
}, { name: "Ancient Warriors Saga - Deception and Betrayal" });
