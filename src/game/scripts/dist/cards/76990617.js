// GENERATED from 76990617.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(76990617, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a \"Melodious\" monster, you can Special Summon this card (from your hand).",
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
    description: "While this Special Summoned card is on the field, all Fairy-Type monsters you control gain 500 ATK and DEF.",
    stat: {
      atk: 500,
      def: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Fairy",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Sonata the Melodious Diva" });
