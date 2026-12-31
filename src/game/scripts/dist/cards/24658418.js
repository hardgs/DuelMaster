// GENERATED from 24658418.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24658418, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When a \"Galaxy\" monster you control is targeted for an attack: You can Special Summon this card from your hand in Defense Position.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "defense",
        });
      }
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When Summoned this way, you can: Immediately after this effect resolves, Xyz Summon 1 \"Galaxy\" Xyz Monster, using only \"Galaxy\" monsters you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "xyz",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            names: ["galaxy"],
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
            names: ["galaxy"],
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
}, { name: "Galaxy Tyranno" });
