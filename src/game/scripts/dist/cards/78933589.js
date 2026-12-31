// GENERATED from 78933589.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(78933589, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Main Phase: You can shuffle up to 2 \"Evolsaur\" monsters from your hand into the Deck, then draw the same number of cards. You can only control 1 face-up \"Primordial Soup\".",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["evolsaur"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 2,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Primordial Soup" });
