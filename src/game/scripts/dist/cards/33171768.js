// GENERATED from 33171768.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_pay } from '../kit.js';

export default defineCard(33171768, (c) => {
  c.continuous({
    range: ["monster"],
    description: "After this card is Fusion Summoned, it gains 1000 ATK for each Synchro, Xyz, and Link Monster used as its material, until the end of the next turn.",
    stat: {
      atk: (g, t) => {
        return (1000 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            isSynchro: true,
            isXyz: true,
            isLink: true,
          },
        }, g)));
      },
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "When your opponent would Special Summon a monster(s) (Quick Effect): You can negate the Summon, and if you do, banish that monster(s).",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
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
    range: ["grave"],
    description: "If this Fusion Summoned card is sent to the GY: You can banish 1 \"Teleport\" Normal or Quick-Play Spell from your GY; Special Summon this card.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["teleport"],
          kind: "spell",
          isQuickPlay: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Axon Kicker Oracle" });
