// GENERATED from 72374522.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(72374522, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "it cannot attack for the rest of this turn",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "any",
          names: ["starving venom fusion dragon"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Thorn Fangs of Violet Poison" });
