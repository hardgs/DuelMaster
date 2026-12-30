// GENERATED from 19504025.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19504025, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "you can negate the effects of face-up cards your opponent controls, up to the number of cards in your Pendulum Zones, instead.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Enneacraft Reset" });
