// GENERATED from 52496105.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(52496105, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It cannot be destroyed by battle (Damage calculation is applied normally).",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "indestructible_battle",
        dur: "end_turn",
        both: false,
      });
    },
  });
  c.trigger({
    range: ["spell"],
    description: "return this card to your hand.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["sent_to_grave"],
      }) : $0);
    },
    mandatory: true,
    event: "sent_to_grave",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Gladiator Beast's Battle Manica" });
