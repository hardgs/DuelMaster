// GENERATED from 76666602.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(76666602, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While an \"Ecclesia\" monster is on the field or in either GY, this card gains 500 ATK, also it is unaffected by other cards' effects.",
    stat: {
      atk: 500,
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "If this card is Special Summoned: You can shuffle up to 2 cards from any GY(s) and/or banishment into the Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: ["grave", "banished"],
          filter: [],
          n: {
            min: 1,
            max: 2,
          },
        },
        pos: "shuffle",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "During the End Phase, if this card is in the GY because it was sent there this turn: You can add 1 \"Dogmatika\" or \"Tri-Brigade\" card from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["dogmatika", "tri-brigade"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "The Dragon that Devours the Dogma" });
