// GENERATED from 68490573.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(68490573, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon up to 2 monsters, that are \"Resonator\" monsters and/or Level 1 Dragon monsters, from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            race: "Dragon",
            names: ["resonator"],
            level: 1,
          },
          n: {
            min: 0,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
  c.activate({
    description: "You can banish this card from your GY;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
        from: "grave",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "chainCard",
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
}, { name: "Time to Stand Up" });
