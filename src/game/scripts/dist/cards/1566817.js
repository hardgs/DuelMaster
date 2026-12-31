// GENERATED from 1566817.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(1566817, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by the activated effects of monsters, except monsters whose Level is equal or lower than this card.",
    props: ["indestructible_effect"],
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can banish up to 3 cards from your GY; increase this card's Level by that number, until the end of this turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: [],
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Cupid Serve" });
