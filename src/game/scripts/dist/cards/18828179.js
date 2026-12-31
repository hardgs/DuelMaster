// GENERATED from 18828179.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18828179, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card by Tributing 1 \"Ocean's Keeper\".",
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
    range: ["monster"],
    description: "You can discard 1 WATER monster to the Graveyard to destroy 1 face-down card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          attribute: "WATER",
          kind: "monster",
          faceUp: false,
        },
      });
    },
  });
}, { name: "Cranium Fish" });
