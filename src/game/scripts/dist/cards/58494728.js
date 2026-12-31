// GENERATED from 58494728.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(58494728, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute Summon this card in face-up Attack Position by Tributing 1 \"Steelswarm\" monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["steelswarm"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "tribute_summoned",
    description: "When this card is Tribute Summoned by Tributing a \"Steelswarm\" monster(s): You can target 1 card your opponent controls; send that target to the Graveyard and gain 1000 Life Points.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "opponent",
        filter: [],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "heal",
        n: 1000,
        who: "me",
      });
    },
  });
}, { name: "Steelswarm Girastag" });
