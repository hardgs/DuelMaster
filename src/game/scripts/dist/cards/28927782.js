// GENERATED from 28927782.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28927782, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can activate 1 of these effects, but you cannot Special Summon monsters for the rest of this turn, except \"Dragunity\" monsters.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 \"Dragunity\" Monster Card in your Spell & Trap Zone; Special Summon it i", "Target 1 \"Dragunity\" monster you control; equip that target with 1 \"Dragunity\" m"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "defense",
        });
      }
    },
  });
}, { name: "Dragunity Legion" });
