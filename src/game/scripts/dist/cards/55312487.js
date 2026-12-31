// GENERATED from 55312487.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(55312487, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When you activate this card: You can also Tribute 1 \"Crusadia\" or \"World Legacy\" monster; if you did, Special Summon 1 \"Crusadia\" or \"World Legacy\" monster, with a different original name, from your Deck or GY. While you control a \"Crusadia\" Link Monster, your opponent's monsters can only target Lin",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          names: ["crusadia", "world legacy"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "grave"],
          filter: {
            names: ["crusadia", "world legacy"],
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
}, { name: "Crusadia Vanguard" });
