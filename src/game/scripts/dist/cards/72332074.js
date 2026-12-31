// GENERATED from 72332074.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(72332074, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control 3 or more \"Super Quantum\" monsters with different names: Shuffle as many cards your opponent controls as possible into the Deck, then your opponent Special Summons 1 monster from their Extra Deck, ignoring its Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "opponent",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "shuffle",
      });
    },
  });
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "You can banish this card and 1 \"Super Quantal Fairy Alphan\" from your Graveyard; activate 1 \"Super Quantal Mech Ship Magnacarrier\" from your Deck.",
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
}, { name: "Super Quantal Alphan Spike" });
