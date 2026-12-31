// GENERATED from 61822419.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61822419, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "For the rest of this Duel, apply the following effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["You cannot activate monster effects in the hand.", "You can Normal Summon Level 5 or higher monsters without Tributing.", "You do not pay LP to activate Spell/Trap Cards. You can banish this card from yo"], "Choose an effect");
      if ((opt === 3)) {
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
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "bottom",
        });
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
    },
  });
}, { name: "Guilt-Gripping Morganite" });
