// GENERATED from 29223325.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(29223325, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 Spell/Trap Card on the field; destroy that target, and if you do, Set 1 \"Artifact\" monster directly from your Deck to your Spell & Trap Zone as a Spell Card.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "spelltrap",
        who: "both",
        filter: {
          kind: "spelltrap",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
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
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["artifact"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        zone: "monster",
      });
    },
  });
}, { name: "Artifact Ignition" });
