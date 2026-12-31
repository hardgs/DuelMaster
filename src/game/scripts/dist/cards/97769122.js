// GENERATED from 97769122.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97769122, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "To activate this card, you must draw it for your normal draw in your Draw Phase, reveal it, and keep it revealed until Main Phase 1. During that Main Phase: You can activate 1 of these effects; ● Send 1 \"Seventh\" Normal Spell from your Deck to the GY; this effect becomes that Spell's effect when tha",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon up to 2 monsters from your Deck, but negate their effects, then i"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              kind: "monster",
            },
            n: {
              min: 2,
              max: 2,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Barian's Chaos Draw" });
