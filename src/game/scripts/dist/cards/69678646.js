// GENERATED from 69678646.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69678646, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Xyz Monsters.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Discard 1 card, and if you do, Special Summon 1 \"tellarknight\" or \"Constellar\" m", "Target face-up monsters your opponent controls, up to the number of \"tellarknigh"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["tellarknight", "constellar"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
            where: "monster",
            who: "opponent",
            filter: {
              names: ["tellarknight", "constellar"],
              kind: "monster",
              faceUp: true,
            },
          },
          prop: "negated_effects",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Stellarnova Bonds" });
