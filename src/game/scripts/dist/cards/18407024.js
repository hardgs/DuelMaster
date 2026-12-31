// GENERATED from 18407024.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18407024, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "When this card inflicts Battle Damage to your opponent by a direct attack, your opponent discards 1 card of their choice.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discardRandom",
        who: "opponent",
        n: 1,
      });
    },
  });
}, { name: "Wattbetta" });
