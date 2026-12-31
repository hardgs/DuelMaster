// GENERATED from 3129527.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3129527, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Special Summon up to 4 \"Sacrificial Sheep Tokens\" (Beast/EARTH/Level 1/ATK 0/DEF 0) in Defense Position (they cannot be Tributed for a Tribute Summon this turn), then if your opponent controls a monster, you can Special Summon 1 \"Swiftwind Panther Warrior\" from your Deck, also for the rest of this t",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "up to 4 \"Sacrificial Sheep Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "EARTH",
        pos: "defense",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["swiftwind panther warrior"],
            race: "Warrior",
            kind: "monster",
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
          who: "me",
          where: "monster",
          filter: {
            isToken: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Sleepy Scapegoats" });
