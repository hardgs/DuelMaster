// GENERATED from 90126061.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90126061, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    description: "At the end of the Battle Phase, if this card battled: You can activate one of the following effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 monster in your GY; attach it to this card as material.", "Target 1 card in your opponent's GY; place it on top of their Deck."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
            where: "grave",
            who: "opponent",
            filter: [],
          },
          pos: "top",
        });
      }
    },
  });
}, { name: "Number 5: Doom Chimera Dragon" });
