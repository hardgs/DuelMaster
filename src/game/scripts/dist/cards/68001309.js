// GENERATED from 68001309.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_target } from '../kit.js';

export default defineCard(68001309, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Subterror\" monsters you control gain 500 ATK and DEF for each Set monster on the field.",
    stat: {
      atk: 500,
      def: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["subterror"],
        kind: "monster",
      }, t, g));
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when a \"Subterror\" monster you control inflicts battle damage to your opponent: You can target 1 \"Subterror\" card in your Graveyard, except \"Subterror Cave Clash\"; add it to your hand.",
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
          names: ["subterror", "subterror cave clash"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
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
}, { name: "Subterror Cave Clash" });
