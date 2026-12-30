// GENERATED from 84305651.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_count_per, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(84305651, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (400 * kit_count_per(g, {
          text: "earth warrior-type synchro monster you control, until the end of the damage step",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "earth warrior-type synchro monster you control, until the end of the damage step",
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
    description: "This card gains 400 ATK for each EARTH Warrior-Type Synchro Monster you control, until the end of the Damage Step.",
  });
  c.trigger({
    range: ["grave"],
    description: "Special Summon that monster to your side of the field.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "by")) ? kit_check_cond(g, {
        t: "event",
        event: "battle_destroyed",
      }) : $0);
    },
    event: "battle_destroyed",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Goyo King" });
