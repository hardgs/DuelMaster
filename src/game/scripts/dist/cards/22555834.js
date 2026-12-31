// GENERATED from 22555834.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(22555834, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is activated: You can send 1 \"Fabled\" monster from your Deck to the GY. You can target 1 \"Fabled\" monster in your GY; discard 2 cards, and if you do, add that monster to your hand. If your \"Fabled\" monster attacks an opponent's monster and you have less cards in your hand than your op",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          names: ["fabled"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["fabled"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 2,
        filter: [],
      });
    },
  });
}, { name: "Stairway to a Fabled Realm" });
