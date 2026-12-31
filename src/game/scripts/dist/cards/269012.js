// GENERATED from 269012.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(269012, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "Level 10 or higher monsters on the field cannot be targeted or destroyed by card effects. If a Level 10 or higher monster on the field destroys a monster by battle and sends it to the Graveyard: The player who controlled the destroyed monster takes 1000 damage.",
    props: ["cannot_be_targeted", "indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        levelMin: 10,
      }, t, g);
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When this card on the field is destroyed by a card effect and sent to the Graveyard: You can add 1 DIVINE monster from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            attribute: "DIVINE",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Mound of the Bound Creator" });
