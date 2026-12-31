// GENERATED from 24839398.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(24839398, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "The equipped monster gains 400 ATK for each Trap in your GY. After damage calculation, if the equipped monster destroyed an opponent's monster by battle or inflicted battle damage to your opponent: You can send this card to the GY; Set 1 Trap from your GY. If a face-up Trap(s) you control would be d",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendSelfGrave",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            kind: "trap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Trap Gatherer" });
