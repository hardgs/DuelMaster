// GENERATED from 52768390.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(52768390, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by Tributing 2 Fiend and/or Fairy monsters.",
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
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by battle.",
  });
  c.trigger({
    range: ["grave"],
    description: "Inflict 700 damage to your opponent.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "destroyed",
      }) : $0);
    },
    mandatory: true,
    event: "destroyed",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 700,
        who: "opponent",
      });
    },
  });
}, { name: "Lord of Darkness" });
