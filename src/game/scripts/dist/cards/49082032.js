// GENERATED from 49082032.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_target } from '../kit.js';

export default defineCard(49082032, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All Xyz Monsters you control gain 800 ATK.",
    stat: {
      atk: 800,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
        isXyz: true,
      }, t, g));
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can discard 1 Spell, then target 1 Xyz Monster you control; Special Summon from your Extra Deck, 1 \"Number C\" monster or 1 \"CXyz\" monster, with the same Type as that monster you control but 1 Rank higher, by using it as material. (This is treated as an Xyz Summon. Transfer its mat",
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
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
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
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Resurgam Xyz" });
