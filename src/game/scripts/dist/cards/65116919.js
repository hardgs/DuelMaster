// GENERATED from 65116919.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65116919, (c) => {
  c.quick({
    range: ["monster", "hand"],
    speed: 3,
    description: "When your opponent activates a monster effect on the field (Quick Effect): You can Special Summon this card from your hand in face-down Defense Position, and if you do, place 1 \"Ghostrick\" Field Spell or \"Ghostrick\" Continuous Trap from your hand or Deck face-up on your field, then if your opponent ",
    condition: (g) => {
      return (((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isMonster()) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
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
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can change this card to face-down Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "facedown",
      });
    },
  });
}, { name: "Ghostrick Spunkie" });
