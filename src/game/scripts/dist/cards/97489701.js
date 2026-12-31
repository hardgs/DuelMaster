// GENERATED from 97489701.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_target } from '../kit.js';

export default defineCard(97489701, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 500 ATK for each Tuner monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            kind: "monster",
            isTuner: true,
          },
        }, g)));
      },
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "attack_declared",
    description: "When an opponent's monster declares an attack: You can target the attacking monster; banish this card, and if you do, negate that attack.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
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
    range: ["banished"],
    description: "During the next End Phase: Special Summon this card banished by this effect.",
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
}, { name: "Red Nova Dragon" });
