// GENERATED from 3679218.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay } from '../kit.js';

export default defineCard(3679218, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "1 \"Knightmare\" monster, except \"Knightmare Mermaid\"\nIf this card is Link Summoned: You can discard 1 card; Special Summon 1 \"Knightmare\" monster from your Deck, then, if this card was co-linked when this effect was activated, you can draw 1 card.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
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
            names: ["knightmare"],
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
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Monsters on the field lose 1000 ATK/DEF, unless they are co-linked.",
    stat: {
      atk: -1000,
      def: -1000,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Knightmare Mermaid" });
