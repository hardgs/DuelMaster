// GENERATED from 31887806.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(31887806, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by battle or card effect the turn it was Special Summoned or flipped face-up.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["hand"],
    description: "You can send this card from your hand to the GY; Special Summon 1 \"Ninja\" monster from your hand in face-up or face-down Defense Position.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendSelfGrave",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["ninja"],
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
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "During your opponent's Main or Battle Phase (Quick Effect): You can Fusion Summon 1 \"Ninja\" Fusion Monster from your Extra Deck, using monsters from your hand or field as material.",
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "fusion",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            names: ["ninja"],
            kind: "monster",
            isFusion: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        mats: {
          t: "cards",
          who: "me",
          where: ["hand", "monster"],
          filter: {
            kind: "monster",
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
}, { name: "Tobari the Sky Ninja" });
