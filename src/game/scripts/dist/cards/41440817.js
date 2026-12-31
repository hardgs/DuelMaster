// GENERATED from 41440817.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(41440817, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    mandatory: true,
    description: "When a monster declares an attack: Target 1 monster on the field; shuffle it into the Deck.",
    condition: (g) => {
      return (g.attack != null);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Jelly Cannon" });
