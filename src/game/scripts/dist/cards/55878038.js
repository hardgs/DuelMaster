// GENERATED from 55878038.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55878038, (c) => {
  c.ignition({
    range: ["banished"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When Summoned this way: You can activate this effect; apply the following effect, based on the Attribute(s) of the monsters banished for the Special Summon, also this card cannot attack for the rest of this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Only LIGHT: Special Summon 1 monster from your GY in Defense Position.", "Only DARK: Shuffle 1 random card from your opponent's hand into the Deck.", "Both LIGHT and DARK: Destroy up to 2 cards on the field."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "defense",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "opponent",
            where: "hand",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "shuffle",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: [],
            n: {
              min: 1,
              max: 2,
            },
          },
        });
      }
    },
  });
}, { name: "Chaos Dragon Levianeer" });
