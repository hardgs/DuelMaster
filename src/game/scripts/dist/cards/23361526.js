// GENERATED from 23361526.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(23361526, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Synchro Summoned: You can activate 1 of these effects; ● Add 1 \"Speedroid\" Spell/Trap from your Deck to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If all materials that were used for the Synchro Summon of this card were \"Speedr"], "Choose an effect");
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
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Hi-Speedroid Cork Shooter" });
