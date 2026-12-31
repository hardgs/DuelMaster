// GENERATED from 80959027.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80959027, (c) => {
  c.ignition({
    range: ["spell", "field"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you have no card in your other Pendulum Zone: You can destroy this card, and if you do, shuffle 1 face-up Spellcaster Pendulum Monster from your Extra Deck into your Main Deck, except \"Mythical Beast Bashilisk\", then draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell resolves.",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Spell",
        n: 1,
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can remove 3 Spell Counters from your field; return 1 \"Mythical Beast\" card from your Pendulum Zone or face-up from your Extra Deck to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["mythical beast"],
            race: "Beast",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Mythical Beast Bashilisk" });
