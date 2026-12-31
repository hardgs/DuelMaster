// GENERATED from 59120809.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(59120809, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by the activated effects of Defense Position monsters.",
    props: ["indestructible_effect"],
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if this card is in the Extra Monster Zone: You can target 1 Level 3 \"Scareclaw\" monster in your GY; Special Summon it, and if you do, add 1 \"Scareclaw\" monster from your Deck to your hand, also you cannot Special Summon monsters for the rest of this turn, except \"Scareclaw\" monsters.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["scareclaw"],
          kind: "monster",
          level: 3,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["scareclaw"],
            kind: "monster",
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
}, { name: "Scareclaw Tri-Heart" });
