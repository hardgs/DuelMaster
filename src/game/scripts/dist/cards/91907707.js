// GENERATED from 91907707.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_matches, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(91907707, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Qli\" monsters you control gain 300 ATK.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["qli"],
        kind: "monster",
      }, t, g));
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "normal_summoned",
    mandatory: true,
    description: "If this card is Normal Summoned without Tributing, or is Special Summoned, its Level becomes 4 and its original ATK becomes 1800.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        value: 4,
        dur: "permanent",
      });
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        value: 1800,
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "normal_summoned",
    mandatory: true,
    description: "If this card is Normal Summoned/Set, it is unaffected by activated effects from any monster whose original Level/Rank is lower than this card's current Level.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    description: "If this card is Tributed: You can target 1 monster on the field; return it to the hand.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? (g.event.reason === "tribute") : $0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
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
}, { name: "Qliphort Carrier" });
