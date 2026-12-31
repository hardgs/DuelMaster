// GENERATED from 69514125.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(69514125, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can target 1 face-up monster your opponent controls; change that target's battle position.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props: ["piercing"],
  });
}, { name: "Avenging Knight Parshath" });
