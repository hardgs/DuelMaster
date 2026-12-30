// GENERATED from 18940556.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(18940556, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can destroy 1 monster in your hand or field",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "both",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "both",
      }) : $0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "destroyFrom",
        n: 1,
        from: "hand",
        filter: {
          where: "hand",
          who: "me",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            faceUp: false,
            pos: "defense",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "facedown",
      });
    },
  });
  c.continuous({
    props: ["attack_all"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card can attack all monsters your opponent controls, once each.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can inflict 1000 damage to your opponent",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Ultimate Conductor Tyranno" });
