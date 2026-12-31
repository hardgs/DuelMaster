// GENERATED from 19828680.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19828680, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "If you have 3 or more other cards in your hand: Discard your entire hand, then you can Special Summon 1 \"Infernity\" monster or 1 Level 8 DARK Dragon Synchro Monster from your GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["infernity"],
            race: "Dragon",
            attribute: "DARK",
            kind: "monster",
            level: 8,
            isSynchro: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Contract with the Void" });
