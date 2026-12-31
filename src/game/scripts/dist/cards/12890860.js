// GENERATED from 12890860.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_target } from '../kit.js';

export default defineCard(12890860, (c) => {
  c.continuous({
    range: ["monster"],
    description: "As long as no monsters on your field or GY share an original name with any monster on your opponent's field or GY, monsters you control cannot be destroyed by card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
  c.ignition({
    range: ["hand"],
    description: "You can send from your hand, Deck, or Extra Deck to the GY, 1 monster with the same original name as a monster on your opponent's field or GY, then target 1 monster on their field or GY; banish it.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "both",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Denial Deity Dotan" });
