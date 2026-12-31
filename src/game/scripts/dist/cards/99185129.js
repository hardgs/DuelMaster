// GENERATED from 99185129.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99185129, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "You can Ritual Summon this card with any \"Nekroz\" Ritual Spell. Must be Ritual Summoned. You can only use each of these effects of \"Nekroz of Clausolas\" once per turn.\n● You can discard this card; add 1 \"Nekroz\" Spell/Trap from your Deck to your hand.\n● (Quick Effect): You can target 1 face-up monst",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["nekroz"],
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        value: 0,
      });
    },
  });
}, { name: "Nekroz of Clausolas" });
