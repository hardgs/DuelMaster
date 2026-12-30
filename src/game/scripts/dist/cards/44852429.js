// GENERATED from 44852429.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(44852429, (c) => {
  c.trigger({
    range: ["grave"],
    description: "Gain 1000 LP for each \"Dark Contract\" card you control.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["battle_destroyed"],
      }) : $0);
    },
    mandatory: true,
    event: "battle_destroyed",
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 1000,
        who: "me",
      });
    },
  });
}, { name: "D/D/D Cursed King Siegfried" });
