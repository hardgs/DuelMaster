// GENERATED from 8396952.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(8396952, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    mandatory: true,
    description: "When this card is Summoned, toss a coin: ● Heads: When a Spell Card is activated, this card's ATK becomes double its original ATK until the End Phase of that turn.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Tails: When a Spell Card is activated, your opponent gains 500 Life Points."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "heal",
          n: 500,
          who: "me",
        });
      }
    },
  });
}, { name: "Arcana Force I - The Magician" });
