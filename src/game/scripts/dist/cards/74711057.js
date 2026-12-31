// GENERATED from 74711057.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(74711057, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 1 face-up \"Elemental HERO\" monster; this card gains ATK equal to the Tributed monster's ATK, until the End Phase.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          names: ["elemental hero"],
          kind: "monster",
          faceUp: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Elemental HERO Terra Firma" });
