// GENERATED from 38275183.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38275183, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When a Spell Card is activated that targets exactly 1 monster on the field: Nega", "When a Spell Card is activated: Send 1 Spell Card from your hand to the Graveyar"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "negate",
          destroy: true,
        });
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "me",
            where: "hand",
            filter: {
              kind: "spell",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "negate",
          destroy: true,
        });
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Spell Shield Type-8" });
