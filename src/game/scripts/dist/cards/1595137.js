// GENERATED from 1595137.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(1595137, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Special Summoned: You can add 1 \"GMX\" card from your Deck to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["GY: Special Summon this card."], "Choose an effect");
      if ((opt === 1)) {
        if ((g.freeMonsterZones(g.player) > 0)) {
          g.specialSummon(g.card, {
            position: "attack",
          });
        }
      }
    },
  });
}, { name: "Evolved Daneen" });
