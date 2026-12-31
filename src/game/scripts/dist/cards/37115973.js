// GENERATED from 37115973.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(37115973, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    mandatory: true,
    description: "If this card is Summoned: Return all \"Number\" Xyz Monsters on the field to the Extra Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["number"],
            kind: "monster",
            isXyz: true,
          },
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
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle with an Xyz Monster.",
    props: ["indestructible_battle"],
  });
  c.continuous({
    range: ["monster"],
    description: "This card is unaffected by the effects of Xyz Monsters.",
    props: ["indestructible_effect"],
  });
}, { name: "Numeral Hunter" });
