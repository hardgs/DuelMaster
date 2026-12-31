// GENERATED from 75157704.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(75157704, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Main Phase: Banish 1 \"Dual Avatar\" Spell/Trap from your GY, except \"Dual Avatar Compact\"; this card's effect becomes that Spell/Trap's effect when that card is activated.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["dual avatar"],
          kind: "spelltrap",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Dual Avatar Compact" });
