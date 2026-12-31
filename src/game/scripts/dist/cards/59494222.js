// GENERATED from 59494222.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59494222, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "At the start of your Main Phase 1: Apply 1 of the following effects until the end of your opponent's turn.",
    condition: (g) => {
      return (((g.phase === "main1") || (("main1" === "main1") && (g.phase === "main2"))) && g.isMyTurn);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Neither player can activate card effects in the GY.", "Neither player can banish cards from the GY.", "Neither player can Special Summon monsters from the GYs."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "lock",
          who: "both",
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "both",
            where: "grave",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 3)) {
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
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Gravekeeper's Inscription" });
