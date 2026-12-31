// GENERATED from 6636319.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6636319, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "You can only Link Summon \"Evil★Twin Ki-sikil Deal\" once per turn. You can send 1 \"Lil-la\" monster from your Deck or Extra Deck to the GY; apply this effect this turn.\n● Each time your opponent activates a card or effect in response to your \"Ki-sikil\" or \"Lil-la\" monster effect activation, draw 1 car",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["lil-la"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Evil★Twin Ki-sikil Deal" });
