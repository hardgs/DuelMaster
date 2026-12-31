// GENERATED from 77765207.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77765207, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects; ● Place 1 \"Centur-Ion\" monster from your Deck in your Spell & Trap Zone as a face-up Continuous Trap. For the rest of this turn, while you control that card, or any card with that same original name, you cannot Special Summon from the Extra Deck, except \"Centur-Ion\" mons",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Set 1 \"Centur-Ion\" Spell/Trap directly from your Deck."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "setCard",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["centur-ion"],
              kind: "spelltrap",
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
}, { name: "Emblema Oath" });
