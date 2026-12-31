// GENERATED from 93860227.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93860227, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a monster(s) is sent from the hand to the GY to activate a card or effect: You can activate 1 of these effects; ● Equip 1 of those monsters to this card as an Equip Spell that gives it 500 ATK.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Draw 1 card."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
    },
  });
}, { name: "Necroquip Princess" });
