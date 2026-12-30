// GENERATED from 71921856.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_count_per, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(71921856, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (100 * kit_count_per(g, {
          text: "xyz material attached to it",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "xyz material attached to it",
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
    description: "This card gains 100 ATK for each Xyz Material attached to it.",
  });
  c.trigger({
    range: ["grave"],
    description: "Special Summon those targets.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["destroyed", "battle_destroyed"],
      }) : $0);
    },
    event: ["destroyed", "battle_destroyed"],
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
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["battlin' boxer"],
          levelMax: 4,
        },
      });
    },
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
}, { name: "Number 79: Battlin' Boxer Nova Kaiser" });
