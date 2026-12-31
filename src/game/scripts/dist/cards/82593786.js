// GENERATED from 82593786.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(82593786, (c) => {
  c.ignition({
    range: ["grave"],
    description: "During either player's Battle Step, while an attack is occurring: You can banish this card from your Graveyard; negate the attack.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Bacon Saver" });
