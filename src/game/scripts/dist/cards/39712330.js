// GENERATED from 39712330.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39712330, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "You can remove from play 1 monster from your Graveyard to Normal Summon or Set 1 Normal Monster from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            kind: "monster",
            isNormal: true,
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
}, { name: "Cry Havoc!" });
