// GENERATED from 100465011.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(100465011, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "Skip your next Draw Phase. When an opponent's monster with ATK greater than or equal to your LP declares a direct attack and you have no cards in your hand: You can banish this card from your GY; negate the attack, and if you do, Special Summon 1 \"Void Ogre Dragon\" monster from your Extra Deck (this",
    condition: (g) => {
      return (len(g.hand(g.player)) === 0);
    },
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
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["void ogre dragon"],
            race: "Dragon",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Zero Gate of the Void" });
