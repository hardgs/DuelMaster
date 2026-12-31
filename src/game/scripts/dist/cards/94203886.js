// GENERATED from 94203886.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(94203886, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a \"Gagaga\" monster other than \"Gagaga Child\", you can Special Summon this card (from your hand).",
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
    description: "When you do: You can target 1 \"Gagaga\" monster you control with a different Level than this card; this card's Level becomes the Level of that monster.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["gagaga"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Gagaga Child" });
