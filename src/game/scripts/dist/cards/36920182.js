// GENERATED from 36920182.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36920182, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects; ● Special Summon 1 monster with 1500 ATK/2100 DEF from your GY.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Shuffle into the Deck, 1 of your \"Visas Starfrost\" and 4 of your monsters with 1"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck"],
            filter: {
              names: ["visas"],
              kind: "monster",
              isSynchro: true,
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
}, { name: "Realm Resonance" });
