// GENERATED from 57554544.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57554544, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If this face-up card in the Field Zone is sent to the Graveyard or banished: Destroy all monsters you control.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["During your Main Phase: You can destroy 1 monster in your hand or you control, a", "If you control no monsters: You can Special Summon 1 FIRE Winged Beast-Type mons"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["fire king"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              race: "Winged Beast",
              attribute: "FIRE",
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
}, { name: "Fire King Island" });
