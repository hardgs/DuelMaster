// GENERATED from 14108995.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14108995, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "All EARTH monsters you control are also treated as \"Vernusylph\" monsters. Once per turn, if you would discard a \"Vernusylph\" monster(s) and 1 card to activate the effect of that \"Vernusylph\" monster in your hand, you can discard only that \"Vernusylph\" monster(s) instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["vernusylph"],
          kind: "monster",
        },
      });
    },
  });
}, { name: "Vernusylph Corolla" });
