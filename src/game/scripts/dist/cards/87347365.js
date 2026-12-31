// GENERATED from 87347365.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87347365, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card is sent from your Deck to the Graveyard: Activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon this card from the Graveyard.", "Add this card from the Graveyard to your hand."], "Choose an effect");
      if ((opt === 1)) {
        if ((g.freeMonsterZones(g.player) > 0)) {
          g.specialSummon(g.card, {
            position: "attack",
          });
        }
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Revival Golem" });
