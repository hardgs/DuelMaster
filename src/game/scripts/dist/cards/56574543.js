// GENERATED from 56574543.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(56574543, (c) => {
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During either player's Damage Step, if a Beast-Warrior-Type \"Bujin\" monster you control battles an opponent's monster: You can banish this card from your Graveyard; that monster you control gains ATK equal to the current ATK of the opponent's monster it is battling until the end of the Damage Step, ",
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
}, { name: "Bujingi Sinyou" });
