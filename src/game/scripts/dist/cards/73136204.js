// GENERATED from 73136204.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(73136204, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can excavate a number of cards from the top of your Deck, equal to the number of cards your opponent controls, send any excavated Plant-Type monsters to the Graveyard, also place the other cards on the bottom of your Deck in any order.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Plant",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "bottom",
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If this card is excavated from the Deck and sent to the Graveyard by a card effect: You can target up to 5 \"Sylvan\" cards in your Graveyard, except \"Sylvan Lotuswain\"; place them on the bottom of your Deck in any order.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 5,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["sylvan", "sylvan lotuswain"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "bottom",
      });
    },
  });
}, { name: "Sylvan Lotuswain" });
