// GENERATED from 32692693.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(32692693, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate this card by placing 7 counters on it. Each time an \"Ursarctic\" monster(s) is Special Summoned from the hand or Extra Deck: You can remove 1 counter from this card; draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during the End Phase: You can target 1 \"Ursarctic\" card in your GY, except \"Ursarctic Radiation\"; shuffle it into the Deck. You can only control 1 \"Ursarctic Radiation\".",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["ursarctic", "ursarctic radiation"],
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
        pos: "shuffle",
      });
    },
  });
}, { name: "Ursarctic Radiation" });
