// GENERATED from 13235258.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(13235258, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 Insect monster you control; equip this card to it. While you control the equipped monster, your opponent's monsters cannot attack Insect monsters, except the equipped monster.",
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
        },
      });
    },
    operation: (g) => {
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    description: "While this card is equipped to a monster, each time your opponent Normal or Special Summons a monster(s), OR activates a card or effect, place 1 Scale Counter on each face-up monster they control. Each monster your opponent controls loses 100 ATK/DEF for each Scale Counter it has.",
    condition: (g) => {
      return (g.flag(g.card, "equip") != null);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Scale",
        n: 1,
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: -100,
        dur: "end_turn",
      });
    },
  });
}, { name: "Corrosive Scales" });
