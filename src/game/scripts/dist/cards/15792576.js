// GENERATED from 15792576.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(15792576, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "tribute_summoned",
    description: "If this card is Tribute Summoned by Tributing one of the following monsters from the field: You can apply that effect.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["LIGHT Fairy: Add 1 LIGHT Fairy or 1 DARK Fiend monster from your Deck to your ha", "DARK Fiend: Send 1 LIGHT Fairy monster and/or 1 DARK Fiend monster from your Dec"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              race: "Fiend",
              attribute: "LIGHT",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "me",
            where: "deck",
            filter: {
              race: "Fiend",
              attribute: "LIGHT",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Sky Scourge Cidhels" });
