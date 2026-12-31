// GENERATED from 78651105.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(78651105, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Normal Summon/Set this card without Tributing, but its original ATK becomes 1900.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        value: 1900,
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 3 monsters to Tribute Summon (but not Set) this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 3,
          },
        },
      });
    },
  });
}, { name: "Beast King Barbaros" });
