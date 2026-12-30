// GENERATED from 24672164.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_count_per, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(24672164, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "fusion material used for its fusion summon",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "fusion material used for its fusion summon",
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
    description: "This card gains 300 ATK for each Fusion Material used for its Fusion Summon.",
  });
  c.ignition({
    range: ["monster"],
    description: "This card can make a second attack during each Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "attack_twice",
        dur: "permanent",
      });
    },
  });
  c.trigger({
    range: ["grave"],
    description: "add it to your hand.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "sent_to_grave",
      }) : $0);
    },
    event: "sent_to_grave",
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
          names: ["melodious"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Bloom Prima the Melodious Choir" });
