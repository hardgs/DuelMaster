// GENERATED from 13893596.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_count_per, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(13893596, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (1000 * kit_count_per(g, {
          text: "normal monster in your graveyard",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "normal monster in your graveyard",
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
    description: "This card gains 1000 ATK for each Normal Monster in your Graveyard.",
  });
  c.trigger({
    range: ["grave"],
    description: "banish it instead.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["left_field"],
      }) : $0);
    },
    mandatory: true,
    event: "left_field",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
}, { name: "Exodius the Ultimate Forbidden Lord" });
