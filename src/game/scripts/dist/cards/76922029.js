// GENERATED from 76922029.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76922029, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    description: "When this card inflicts battle damage to your opponent: You can activate 1 of these effects; ● Discard 1 random card from their hand.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Send the top 2 cards of their Deck to the GY."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "both",
            where: "deck",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Don Zaloog" });
