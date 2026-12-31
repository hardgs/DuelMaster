// GENERATED from 39153655.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(39153655, (c) => {
  c.ignition({
    range: ["spell", "field"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can target 1 \"D/D\" monster you control; change its Level to 4, and if you do, it gains 400 ATK and DEF (even if this card leaves the field).",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["d/d"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 400,
        dur: "end_turn",
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "pendulum_summoned",
    description: "When this card is Pendulum Summoned from the hand, while you control a \"D/D\" monster other than \"D/D Cerberus\": You can target 1 Continuous Spell Card in your Graveyard; add it to your hand.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["d/d", "d/d cerberus"],
          kind: "monster",
        },
      }, g)) > 0) : $0);
    },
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
          kind: "spell",
          isContinuous: true,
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
}, { name: "D/D Cerberus" });
