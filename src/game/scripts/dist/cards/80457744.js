// GENERATED from 80457744.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(80457744, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a face-up Tuner monster, you can Special Summon this card from your hand in face-up Defense Position.",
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
  c.continuous({
    range: ["monster"],
    description: "All Warrior-Type monsters you control gain 300 ATK.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Warrior",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Boost Warrior" });
