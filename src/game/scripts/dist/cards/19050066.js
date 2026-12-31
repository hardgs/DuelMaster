// GENERATED from 19050066.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19050066, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "at the start of the Battle Phase: You can add 1 monster with 300 ATK/200 DEF from your Deck to your hand, then destroy this card.",
    condition: (g) => {
      return (((g.phase === "battle") || (("battle" === "main1") && (g.phase === "main2"))) && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
            atk: 300,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["hand"],
    description: "When your monster is destroyed by battle: You can Special Summon this card from your hand.",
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
}, { name: "Performapal Barokuriboh" });
