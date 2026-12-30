// GENERATED from 65612454.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(65612454, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It gains 100 ATK for each Thunder-Type monster in your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 100,
        def: 0,
        dur: "permanent",
      });
    },
  });
  c.continuous({
    stat: {
      atk: 1000,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "grave",
            kind: "monster",
            faceUp: true,
            race: "Thunder",
          },
        },
      });
    },
    description: "You can send this face-up card from the field to the Graveyard to have 1 face-up Thunder-Type monster you control gain 1000 ATK.",
  });
}, { name: "Wattcube" });
