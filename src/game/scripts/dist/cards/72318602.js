// GENERATED from 72318602.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(72318602, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "when your opponent activates a card or effect while you control a \"Red Dragon Archfiend\" monster: You can send this card from your hand to the Graveyard; this turn, monsters you control cannot be destroyed by your opponent's card effects.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendSelfGrave",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Red Gardna" });
