// GENERATED from 81816475.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(81816475, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can banish this card from your Graveyard; take 1 Xyz Material from a monster your opponent controls and attach it to an Xyz Monster you control as Xyz Material.",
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
}, { name: "Overlay Eater" });
