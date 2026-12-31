// GENERATED from 56787189.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56787189, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your opponent Special Summons a Ritual, Fusion, Synchro, Xyz, and/or Link Monster(s) (except during the Damage Step): You can activate 1 of these effects; ● Add 1 \"Fallen of Albaz\", or 1 monster that mentions it, from your Deck to your hand.",
    condition: (g) => {
      return (g.event.player !== g.player);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 \"Fallen of Albaz\", or 1 monster that mentions it, from your han"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              names: ["fallen of albaz"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "New Frontier" });
