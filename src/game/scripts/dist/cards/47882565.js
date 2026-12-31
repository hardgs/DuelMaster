// GENERATED from 47882565.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(47882565, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "During either player's Main Phase: Target 1 \"Cipher\" Xyz Monster you control; Special Summon from your Extra Deck, 1 \"Cipher\" Xyz Monster that is 1 Rank higher than that target, by using that target as the Xyz Material. (This Special Summon is treated as an Xyz Summon. Xyz Materials attached to that",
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
          names: ["cipher"],
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["This card gains 500 ATK for each Level 4 or higher monster you control."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 500,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Rank-Up-Magic Cipher Ascension" });
