// GENERATED from 15943341.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(15943341, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Set 1 \"Magic Cylinder\" directly from your Deck or GY. If Set from the Deck, it can be activated this turn. When you activate \"Magic Cylinder\": You can banish this card from your GY; double that damage inflicted to your opponent.",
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
}, { name: "Magical Cylinders" });
