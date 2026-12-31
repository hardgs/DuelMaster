// GENERATED from 34086406.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34086406, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can detach 1 Xyz Material from this card to activate 1 of these effects; ● Send 1 card from your Deck to the Graveyard.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Choose 1 monster from your Deck and place it on top of your Deck."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "top",
        });
      }
    },
  });
}, { name: "Lavalval Chain" });
