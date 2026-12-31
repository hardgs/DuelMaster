// GENERATED from 91668078.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91668078, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 2,
    event: "sent_to_grave",
    mandatory: true,
    description: "If a card(s) is sent to the GY, except \"In Papa's Footsteps\": Banish up to 5 cards from your GY, face-down, then if 7 or more of your cards are currently banished face-down, your opponent banishes as many cards as possible from their GY (max. 5) face-down.",
    condition: (g) => {
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: [],
          n: {
            min: 1,
            max: 5,
          },
        },
      });
    },
  });
}, { name: "In Papa's Footsteps" });
