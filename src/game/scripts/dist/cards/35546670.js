// GENERATED from 35546670.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay } from '../kit.js';

export default defineCard(35546670, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Mekk-Knight\" monsters on the field gain 300 ATK/DEF.",
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["mekk-knight"],
        kind: "monster",
      }, t, g);
    },
  });
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can discard 1 \"Mekk-Knight\" monster or 1 \"World Legacy\" card; draw 1 card. You can banish 8 \"Mekk-Knight\" monsters with different names from your GY and/or face-up from your field; send your opponent's entire hand and Extra Deck to the GY.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["mekk-knight", "world legacy"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["mekk-knight"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 8,
            max: 8,
          },
        },
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "opponent",
          where: ["extra", "deck", "hand"],
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "World Legacy Scars" });
