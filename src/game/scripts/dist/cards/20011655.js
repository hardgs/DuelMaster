// GENERATED from 20011655.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(20011655, (c) => {
  c.ignition({
    range: ["hand"],
    description: "(This card is always treated as an \"Archfiend\" card.)\nIf you control no monsters, you can Special Summon this card (from your hand).",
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
}, { name: "Beast of Talwar - The Sword Summit" });
