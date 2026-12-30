// GENERATED from 10204849.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(10204849, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon it, but negate its effects",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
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
  c.trigger({
    range: ["spell"],
    description: "destroy that monster.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
  c.continuous({
    stat: {
      atk: 700,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "equipped",
        },
      });
    },
    description: "The equipped monster gains 700 ATK.",
  });
  c.trigger({
    event: "left_field",
    range: ["spell"],
    mandatory: true,
    description: "When the equipped monster leaves the field, destroy this card.",
    condition: (g) => {
      let uid = g.flag(g.card, "equip");
      return (((uid != null) && (g.eventCard != null)) && (g.eventCard.uid === uid));
    },
    operation: (g) => {
      g.destroy([g.card]);
    },
  });
}, { name: "Fleuret de Fleur" });
