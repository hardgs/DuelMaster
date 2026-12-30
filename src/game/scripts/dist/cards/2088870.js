// GENERATED from 2088870.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_count_per, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(2088870, (c) => {
  c.trigger({
    range: ["monster"],
    description: "Destroy all face-up monsters on the field, except Reptile-Type \"Worm\" monsters.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["flipped", "flip_summoned"],
      }) : $0);
    },
    event: ["flipped", "flip_summoned"],
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            faceUp: true,
            race: "Reptile",
            names: ["worm"],
            exclude: "reptile-type",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (500 * kit_count_per(g, {
          text: "reptile-type \"worm\" monster in your graveyard",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "reptile-type \"worm\" monster in your graveyard",
        }));
      },
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 500 ATK for each Reptile-Type \"Worm\" monster in your Graveyard.",
  });
}, { name: "Worm Victory" });
