// GENERATED from 31548814.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(31548814, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Send 1 \"Void\" Spell/Trap Card from your hand or face-up from your field to the Graveyard; Special Summon up to 3 \"Infernoid\" monsters from your Deck, whose total Levels exactly equal 8, ignoring their Summoning conditions.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          names: ["void"],
          kind: "spelltrap",
          faceUp: true,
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
          where: "deck",
          filter: {
            names: ["infernoid"],
            kind: "monster",
          },
          n: {
            min: 3,
            max: 3,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Void Feast" });
