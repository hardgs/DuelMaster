// GENERATED from 82103466.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(82103466, (c) => {
  c.trigger({
    range: ["grave"],
    description: "You can pay half your LP;",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "destroyed",
        who: "opponent",
      }) : $0);
    },
    event: "destroyed",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLpHalf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
  c.continuous({
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be targeted by card effects.",
  });
  c.trigger({
    range: ["monster"],
    description: "negate the effects of that monster while it is face-up on the field (but its effects can still be activated), also its ATK becomes half its original ATK.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "attack_declared",
      }) : $0);
    },
    mandatory: true,
    event: "attack_declared",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Divine Serpent Geh" });
