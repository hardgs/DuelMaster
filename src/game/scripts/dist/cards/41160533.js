// GENERATED from 41160533.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(41160533, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "At the start of your Battle Phase, for each Plant-Type monster your opponent currently controls, this card gains 1 additional attack during each Battle Phase this turn.",
    condition: (g) => {
      return (((g.phase === "battle") || (("battle" === "main1") && (g.phase === "main2"))) && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Each time this card destroys a Plant-Type monster by battle: Inflict 300 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Rose Tentacles" });
