// GENERATED from 13758665.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13758665, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Negate the effect of your opponent's first Trap Card or effect that resolves each turn while you control a Spellcaster monster, and if you do, destroy that card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "opponent",
          where: "spelltrap",
          filter: {
            race: "Spellcaster",
            kind: "trap",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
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
    },
  });
}, { name: "Magician's Left Hand" });
