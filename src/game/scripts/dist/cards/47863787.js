// GENERATED from 47863787.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(47863787, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Set this card from your hand to your Spell & Trap Zone as a Spell Card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["hand"],
    description: "When an \"Artifact\" card(s) is destroyed and sent to your Graveyard (except during the Damage Step): You can Special Summon this card from your hand.",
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
}, { name: "Artifact Labrys" });
