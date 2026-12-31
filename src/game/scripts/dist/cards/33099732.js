// GENERATED from 33099732.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33099732, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can activate 1 of these effects (but you can only use each effect of \"Overload Future Fusion\" once per turn); ● Reveal 1 Fusion Monster in your Extra Deck and send 1 material whose name is mentioned on it from your Deck to the GY, but for the rest of this turn, you cannot Special Summon, nor act",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Fusion Summon 1 DARK Machine Fusion Monster from your Extra Deck, by banishing i"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "fusion",
          sel: {
            t: "search",
            who: "me",
            where: "extra",
            filter: {
              race: "Machine",
              attribute: "DARK",
              kind: "monster",
              isFusion: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          mats: {
            t: "cards",
            who: "me",
            where: "grave",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Overload Future Fusion" });
