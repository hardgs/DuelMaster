// GENERATED from 98349765.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98349765, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects (but you can only use each effect of \"Layer 19: \"Preventing the Invasion! The Pitch-Black Super Quantum!!\"\" once per turn); ● Target 1 Attack Position monster on the field; change it to Defense Position.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If you control a \"Super Quant\" monster: Special Summon 1 \"Super Quant\" monster f", "Set 1 \"Super Quant\" Trap from your Deck. It can be activated this turn."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["super quant"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "defense",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "setCard",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["super quant"],
              kind: "trap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Layer 19: \"Preventing the Invasion! The Pitch-Black Super Quantum!!\"" });
