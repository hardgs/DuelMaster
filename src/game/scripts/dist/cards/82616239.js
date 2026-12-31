// GENERATED from 82616239.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(82616239, (c) => {
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "(This card is always treated as \"Water Dragon\".)\nYou can banish this card you control; Special Summon 3 Level 5 or lower Dinosaur monsters (WATER or WIND) from your Deck in Defense Position (but their effects are negated), also you cannot Special Summon from the Extra Deck for the rest of this turn,",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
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
          where: "deck",
          filter: {
            race: "Dinosaur",
            attribute: "WATER",
            kind: "monster",
            levelMax: 5,
          },
          n: {
            min: 3,
            max: 3,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Light Water Dragon" });
