// GENERATED from 86274272.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(86274272, (c) => {
  c.continuous({
    range: ["monster"],
    description: "(You do not use \"Polymerization\".) If this card attacks, it is unaffected by other cards' effects until the end of the Damage Step.",
    props: ["indestructible_effect"],
  });
  c.quick({
    range: ["banished"],
    speed: 2,
    description: "You can return this card you control to the Extra Deck, then target 2 of your banished monsters (1 \"Ritual Beast Tamer\" monster and 1 \"Spiritual Beast\" monster); Special Summon them in Defense Position.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "banished",
        who: "me",
        filter: {
          names: ["ritual beast tamer", "spiritual beast"],
          race: "Beast",
          kind: "monster",
          isRitual: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Ritual Beast Ulti-Apelio" });
