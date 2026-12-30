// GENERATED from 72677437.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_count_per, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(72677437, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (500 * kit_count_per(g, {
          text: "reptile-type monster in your graveyard",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "reptile-type monster in your graveyard",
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
    description: "This card gains 500 ATK for each Reptile-Type monster in your Graveyard.",
  });
  c.trigger({
    range: ["grave"],
    description: "Special Summon this card.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["battle_destroyed"],
        reason: "battle",
      }) : $0);
    },
    event: "battle_destroyed",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Vennominon the King of Poisonous Snakes" });
