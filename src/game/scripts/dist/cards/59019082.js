// GENERATED from 59019082.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59019082, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Each time a card(s) is sent from your Deck to the GY by the effect of a \"Lightsworn\" monster you control, except \"Garoth, Lightsworn Warrior\": Send the top 2 cards of your Deck to the GY, then draw 1 card for each \"Lightsworn\" monster sent to the GY by this effect.",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        who: "me",
        n: 2,
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Garoth, Lightsworn Warrior" });
