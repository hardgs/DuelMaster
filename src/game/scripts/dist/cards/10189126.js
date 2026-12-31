// GENERATED from 10189126.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10189126, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "When this card inflicts Battle Damage to your opponent's Life Points, draw 1 card from your Deck.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Masked Sorcerer" });
