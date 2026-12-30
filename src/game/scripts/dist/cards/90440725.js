// GENERATED from 90440725.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(90440725, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card as an Effect Monster (Machine/EARTH/Level 4/ATK ?/DEF ?).",
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "opponent",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "opponent",
      }) : $0);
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
  c.trigger({
    description: "Set this card in its Spell & Trap Zone.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "phase_start",
        who: "opponent",
      }) : $0)) ? kit_check_cond(g, {
        t: "phase",
        phase: "end",
        who: "opponent",
      }) : $1);
    },
    mandatory: true,
    event: "phase_start",
    operation: async (g) => {
      await kit_op(g, {
        op: "noop",
      });
    },
  });
}, { name: "Cyber Shadow Gardna" });
