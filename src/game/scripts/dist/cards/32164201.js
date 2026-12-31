// GENERATED from 32164201.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(32164201, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If your opponent's LP are at least 2000 higher than yours, you can Special Summon this card (from your hand).",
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
    description: "You can target 1 \"Utopia\" monster you control; equip this card you control to it as an Equip Spell that gives it 1000 ATK.",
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
          names: ["utopia"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "ZW - Pegasus Twin Saber" });
