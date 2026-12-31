// GENERATED from 32104431.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(32104431, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Discard 1 \"Destruction Sword\" card; Special Summon 1 \"Buster Blader\" monster from the Deck.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["destruction sword"],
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
            names: ["buster blader"],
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
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "You can banish this card from your Graveyard; Fusion Summon 1 \"Buster Blader, the Dragon Destroyer Swordsman\" from your Extra Deck, by banishing Fusion Materials listed on it from your Graveyard.",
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
}, { name: "Destruction Sword Memories" });
