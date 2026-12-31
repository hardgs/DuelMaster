// GENERATED from 12385638.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(12385638, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "You can banish this card from your Graveyard; the first time you would take battle damage from a battle involving a \"Kozmo\" monster you control this turn, gain that much LP, instead.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Kozmourning" });
