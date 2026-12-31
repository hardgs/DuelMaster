// GENERATED from 31434645.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31434645, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You cannot declare attacks, except with Zombie monsters. You can only use each of the following effects of \"Cursed Eldland\" once per turn.\n● You can pay 800 LP; add 1 \"Eldlich\" monster or 1 \"Golden Land\" Spell/Trap from your Deck to your hand.\n● If this card is sent from the Spell & Trap Zone to the",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["eldlich", "golden land"],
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
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["eldlich", "golden land"],
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Cursed Eldland" });
