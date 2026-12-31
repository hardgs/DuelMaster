// GENERATED from 21887175.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21887175, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While this Link Summoned card is on the field, your opponent cannot target this card with card effects, also their monsters cannot target monsters for attacks, except this one.",
    props: ["cannot_be_targeted"],
  });
  c.ignition({
    range: ["monster"],
    description: "If this Link Summoned card you control is sent to your GY by an opponent's card: You can shuffle 1 card on the field into the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Mekk-Knight Crusadia Avramax" });
