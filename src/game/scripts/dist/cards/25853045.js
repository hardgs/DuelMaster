// GENERATED from 25853045.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_target } from '../kit.js';

export default defineCard(25853045, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can also Xyz Summon this card by using a Rank 3 WATER Xyz Monster you control that has no Xyz Materials as the Xyz Material.",
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "xyz",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            attribute: "WATER",
            kind: "monster",
            isXyz: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        mats: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each Xyz Material attached to it.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            isXyz: true,
          },
        }, g)));
      },
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this card destroys an opponent's monster by battle: You can target 1 Spell/Trap Card your opponent controls; destroy that target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "spelltrap",
        who: "opponent",
        filter: {
          kind: "spelltrap",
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
}, { name: "Full Armored Black Ray Lancer" });
