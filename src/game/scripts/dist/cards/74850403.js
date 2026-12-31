// GENERATED from 74850403.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74850403, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Your opponent cannot target Spellcaster-Type monsters you control with Spell Cards or effects. If a face-up \"Magician\" Pendulum Monster Card(s) leaves your Monster Zone or Pendulum Zone: Add 1 \"Magician\" Pendulum Monster from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["magician"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Star Pendulumgraph" });
