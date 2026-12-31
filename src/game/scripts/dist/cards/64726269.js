// GENERATED from 64726269.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(64726269, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "special_summoned",
    description: "When this card is Special Summoned: You can Special Summon 1 \"Star Seraph\" monster from your hand, then you can place 1 LIGHT monster from your Graveyard on top of your Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Once per turn, while this card has Xyz Material, if a monster(s) is Special Summ"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
    },
  });
}, { name: "Star Seraph Scale" });
