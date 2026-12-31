// GENERATED from 44843954.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(44843954, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Add 1 \"Nemleria\" monster from your Deck to your hand, then, if you have a face-up \"Dreaming Nemleria\" in your Extra Deck, your opponent cannot activate cards or effects when a \"Nemleria\" monster(s) is Normal or Special Summoned this turn. You can place this card from your GY on the bottom of the Dec",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          names: ["dreaming nemleria"],
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Sweet Dreams, Nemleria" });
