// GENERATED from 6713443.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(6713443, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Banish 7 \"Fire Formation\" Spell/Trap Cards from your Graveyard; Special Summon as many \"Fire Fist\" monsters as possible from your Graveyard, then you can Set \"Fire Formation\" Spell/Trap Cards directly from your Deck, except \"Ultimate Fire Formation - Seito\", up to the number of monsters Special Summ",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 7,
        filter: {
          names: ["fire formation"],
          kind: "spelltrap",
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
          where: "grave",
          filter: {
            names: ["fire fist"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["fire formation"],
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Ultimate Fire Formation - Seito" });
