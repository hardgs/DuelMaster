// GENERATED from 89875646.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89875646, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects (but you can only use each effect of \"Triple Borrel Launch\" once per turn); ● Shuffle 1 Dragon monster from your GY into the Deck, then you can Special Summon 1 \"Rokket\" monster with a different name from your Deck.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Shuffle 2 Dragon monsters from your GY into the Deck, then add 1 Field Spell fro", "Shuffle 3 Dragon monsters from your GY into the Deck, then shuffle up to 3 monst"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              race: "Dragon",
              kind: "monster",
            },
            n: {
              min: 2,
              max: 2,
            },
          },
          pos: "shuffle",
        });
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              kind: "spell",
              isFieldSpell: true,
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
          op: "toDeck",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              race: "Dragon",
              kind: "monster",
            },
            n: {
              min: 3,
              max: 3,
            },
          },
          pos: "shuffle",
        });
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "opponent",
            where: "grave",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 3,
            },
          },
          pos: "shuffle",
        });
      }
    },
  });
}, { name: "Triple Borrel Launch" });
