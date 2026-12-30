// GENERATED from 10509340.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(10509340, (c) => {
  c.trigger({
    range: ["monster"],
    description: "Negate the effects of an opponent's monster destroyed by battle with this card (including in the Graveyard).",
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
}, { name: "Ancient Gear Beast" });
