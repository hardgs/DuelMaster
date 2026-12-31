// GENERATED from 54734082.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54734082, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control a \"Magnet Warrior\" monster whose original Level is 4 or lower: Special Summon 1 Level 4 or lower \"Magnet Warrior\" monster from your Deck with a different name than the cards you control, also for the rest of this turn after this card resolves, \"Magnet Warrior\" and \"Magna Warrior\" mons",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["magnet warrior", "magna warrior"],
            race: "Warrior",
            kind: "monster",
            levelMax: 4,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_battle",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["magnet warrior", "magna warrior"],
            race: "Warrior",
            kind: "monster",
            levelMax: 4,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_effect",
        dur: "end_turn",
      });
    },
  });
}, { name: "Magnet Induction" });
