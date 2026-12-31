// GENERATED from 2602411.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(2602411, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can target 1 \"Buster Blader\" you control; equip this monster from your hand or your side of the field to that target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          names: ["buster blader"],
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave"],
    description: "You can send this Equip Card to the Graveyard, then target 1 \"Destruction Sword\" monster in your Graveyard, except \"Wizard Buster Destruction Sword\"; add it to your hand.",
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
          names: ["destruction sword", "wizard buster destruction sword"],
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
}, { name: "Wizard Buster Destruction Sword" });
