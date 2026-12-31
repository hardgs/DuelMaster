// GENERATED from 26684111.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26684111, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 \"The Sanctuary in the Sky\" directly from your Deck, or add 1 monster that mentions \"The Sanctuary in the Sky\" from your Deck to your hand, then, if \"The Sanctuary in the Sky\" is on the field or in either GY, you can gain 500 LP for each \"Hyperion\" and \"The Agent\" monster you control. If y",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["the sanctuary in the sky"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "The Sacred Waters in the Sky" });
