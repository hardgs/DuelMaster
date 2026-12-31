// GENERATED from 79759367.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79759367, (c) => {
  c.activate({
    range: ["grave"],
    speed: 3,
    description: "When a monster effect is activated, if you have no monsters in your Graveyard: Negate the activation, then if you control \"Madolche Puddingcess\", shuffle 1 random card from your opponent's hand into the Deck.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "opponent",
          where: "hand",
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
}, { name: "Madolche Nights" });
