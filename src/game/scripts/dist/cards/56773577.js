// GENERATED from 56773577.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(56773577, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "While a \"Gravekeeper's\" monster(s) and \"Necrovalley\" are both on the field, monsters your opponent controls lose 500 ATK/DEF.",
    stat: {
      atk: -500,
      def: -500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["gravekeeper's", "necrovalley"],
        kind: "monster",
      }, t, g));
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card in your possession is destroyed by an opponent's effect and sent to your GY: You can Set 1 \"Necrovalley\" Spell/Trap directly from your Deck, except \"Necrovalley Temple\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["necrovalley"],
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
}, { name: "Necrovalley Temple" });
