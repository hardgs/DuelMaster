// GENERATED from 41517968.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(41517968, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
    props: ["piercing"],
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "destroyed",
    mandatory: true,
    description: "If this card is destroyed: Target 1 monster your opponent controls; destroy that target.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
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
        },
      });
    },
    operation: async (g) => {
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
}, { name: "Elemental HERO Darkbright" });
