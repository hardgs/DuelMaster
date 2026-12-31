// GENERATED from 32354768.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32354768, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is activated: Add 1 \"Zefra\" monster from your Deck to your hand. When you Ritual Summon using a \"Zefra\" monster, or Special Summon using a \"Zefra\" monster as Material, you can activate these effects depending on the monster Summoned, once per turn per effect: ● Ritual: Shuffle 1 monst",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Fusion: Special Summon 1 monster from your hand.", "Synchro: Choose 1 monster from your Deck and place it on top of your Deck.", "Xyz: Draw 1 card, then discard 1 card."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
      if ((opt === 2)) {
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
          pos: "top",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
      }
    },
  });
}, { name: "Oracle of Zefra" });
