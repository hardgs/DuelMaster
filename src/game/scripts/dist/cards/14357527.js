// GENERATED from 14357527.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(14357527, (c) => {
  c.ignition({
    range: ["banished"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Main Phase, if this card in its owner's control is destroyed or banished by an opponent's card effect: You can Special Summon this card.",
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
    description: "during the End Phase: You can target 1 other Insect monster you control; it gains 1000 ATK.",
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
          race: "Insect",
          kind: "monster",
          excludeSelf: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "Heavy Beetrooper Mighty Neptune" });
