// GENERATED from 92015800.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(92015800, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle with a monster of the same Attribute, also cannot be destroyed by the activated effects of your opponent's monsters with the same Attribute.",
    props: ["indestructible_battle"],
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target 1 monster in your opponent's GY; detach 1 material from this card, and if you do, attach that target to this card as material.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "opponent",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Number 76: Harmonizer Gradielle" });
