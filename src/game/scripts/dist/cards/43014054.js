// GENERATED from 43014054.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(43014054, (c) => {
  c.trigger({
    range: ["grave"],
    description: "inflict 2000 damage to the player that Synchro Summoned, and the Synchro Monster that used this card as a Synchro Material Monster gains 2000 ATK until the End Phase.",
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
        op: "damage",
        n: 2000,
        who: "opponent",
      });
    },
  });
}, { name: "Vice Berserker" });
