// GENERATED from 42138622.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42138622, (c) => {
  c.quick({
    range: ["hand", "set"],
    speed: 3,
    description: "When your opponent activates a Normal or Quick-Play Spell Card or effect, or a monster effect, while you control a Zombie monster and \"Call of the Haunted\" (except during the Damage Step): Your opponent tosses a coin and their activated effect becomes the following effect.\n● Heads: \"Your opponent mu",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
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
}, { name: "Vortex of Time" });
