// GENERATED from 54408264.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(54408264, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "Target 1 Normal Monster, 1 \"Magikey\" monster, or 1 \"Magikey Maftea\" in your GY; shuffle it into the Deck, then if you activated this card in response to your opponent's card or effect activation, Normal Monsters and \"Magikey\" monsters you control (except Tokens) are unaffected by that opponent's car",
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
          names: ["magikey", "magikey maftea"],
          kind: "monster",
          isNormal: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Magikey Battle" });
