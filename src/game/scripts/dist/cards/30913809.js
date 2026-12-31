// GENERATED from 30913809.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30913809, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Standby Phase, if \"Light Barrier\" is not in your Field Zone: Toss a coin. If tails, the following effects are negated until your next Standby Phase.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Fairy monsters you control gain 300 ATK/DEF.", "You can discard 1 card; add 2 \"Arcana Force\" monsters with different names from "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              race: "Fairy",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          atk: 300,
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["arcana force"],
              kind: "monster",
            },
            n: {
              min: 2,
              max: 2,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Light Force" });
