// GENERATED from 44968459.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_pay } from '../kit.js';

export default defineCard(44968459, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "During the Battle Phase, if you control a \"Silent Magician\" monster, and have more cards in your hand than your opponent: Each player draws until they have 6 cards in their hand. This card's activation and effect cannot be negated.",
    condition: (g) => {
      return (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["silent magician"],
          kind: "monster",
        },
      }, g)) > 0);
    },
    operation: (g) => {
    },
  });
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "You can banish this card from your Graveyard; add 1 \"Silent Magician\" monster from your Deck to your hand.",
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
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["silent magician"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Silent Burning" });
