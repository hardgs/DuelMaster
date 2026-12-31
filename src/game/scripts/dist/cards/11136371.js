// GENERATED from 11136371.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11136371, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Send all cards in your Spell & Trap Card Zone to the Graveyard. Place as many \"Crystal Beast\" monsters as possible from your Graveyard in your Spell & Trap Card Zone, face-up, as Continuous Spell Cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "spelltrap",
          filter: {
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During the End Phase, destroy all face-up \"Crystal Beast\" cards you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["crystal beast"],
            race: "Beast",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Counter Gem" });
