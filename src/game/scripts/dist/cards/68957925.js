// GENERATED from 68957925.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(68957925, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Apply this effect depending on the number of different original Attributes of the Link Monsters on the field.\n● 1: All Link Monsters you control gain 500 ATK.\n● 2: All Link Monsters your opponent controls lose 1000 ATK.\n● 3: Gain 1500 LP.\n● 4: Inflict 2000 damage to your opponent.\n● 5: Special Summo",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            isLink: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 500,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            isLink: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: -1000,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "opponent",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
            atkMin: 2500,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            atkMax: 3000,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Link Party" });
