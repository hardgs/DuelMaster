// GENERATED from 57108202.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57108202, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "● Once per turn, while in Attack Position: You can target 1 \"Morphtronic\" monster in your Graveyard; banish that target and add 1 \"Morphtronic\" monster with the same Level as the target from your Deck to your hand.\n● Once per turn, while in Defense Position: You can send 1 \"Morphtronic\" monster from",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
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
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            names: ["morphtronic"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["morphtronic"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Morphtronic Remoten" });
