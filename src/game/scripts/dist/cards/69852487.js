// GENERATED from 69852487.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69852487, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If an Xyz Monster(s) is on the field: You can Special Summon this card from your hand.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can send 1 other card from your hand or field to the GY; add 1 \"Xyz\", \"Onomat\", \"Zexal\", or \"Number\" Spell/Trap, from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["xyz", "onomat", "zexal", "number"],
            kind: "spelltrap",
            isXyz: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Astraltopia" });
