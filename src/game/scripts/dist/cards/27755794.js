// GENERATED from 27755794.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27755794, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you have \"Mystical Space Typhoon\" in your GY, or your opponent controls no Spells/Traps, you can Special Summon this card (from your hand).",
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
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a \"Radiant Typhoon\" Quick-Play Spell Card or \"Mystical Space Typhoon\" is activated (except during the Damage Step): You can Special Summon 1 \"Radiant Typhoon\" monster from your Deck with a different name than the monsters you control, also you cannot Special Summon for the rest of this turn, exce",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["radiant typhoon"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Radiant Typhoon Meghala" });
