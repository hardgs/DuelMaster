// GENERATED from 8953369.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(8953369, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target 1 monster on the field; banish 1 monster with 1500 ATK/2100 DEF from your hand, your GY, or face-up on either field, and if you do, the targeted monster gains 1500 ATK.",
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
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            kind: "monster",
            atk: 1500,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 1500,
        dur: "end_turn",
      });
    },
  });
  c.trigger({
    range: ["banished"],
    speed: 2,
    event: "banished",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is banished and you control a \"Kashtira\" monster: You can target 1 Effect Monster your opponent controls; negate its effects until the end of this turn.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["kashtira"],
          kind: "monster",
        },
      }, g)) > 0) : $0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
          isEffect: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
}, { name: "Kashtira Overlap" });
