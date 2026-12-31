// GENERATED from 19673561.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19673561, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when your Spellcaster monster destroys a monster by battle: You can draw 1 card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If a \"Witchcrafter\" monster you control would discard to activate an effect, you", "During your End Phase, if you control a \"Witchcrafter\" monster, while this card "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "self",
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
}, { name: "Witchcrafter Scroll" });
