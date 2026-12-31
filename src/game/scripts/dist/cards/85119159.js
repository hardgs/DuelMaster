// GENERATED from 85119159.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(85119159, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is activated: You can add 1 \"Onomat\" card from your Deck to your hand, except \"Onomatopickup\". You can target 1 \"Zubaba\", \"Gagaga\", \"Gogogo\", or \"Dododo\" monster you control; all monsters you currently control become that monster's Level until the end of this turn (even if this card l",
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
          names: ["zubaba", "gagaga", "gogogo", "dododo"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Onomatopickup" });
