// GENERATED from 38409239.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38409239, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Apply these effects in sequence, based on the number of banished Fish monsters.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1+: Your Fish monsters cannot be destroyed by battle this turn.", "4+: The activation and effects of Fish monster effects activated on your field c", "8+: Special Summon 1 Fish Synchro Monster from your Extra Deck. (This is treated"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              race: "Fish",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "indestructible_battle",
          dur: "end_turn",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck"],
            filter: {
              race: "Fish",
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
}, { name: "Ghoti Cosmos" });
