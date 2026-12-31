// GENERATED from 10236520.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(10236520, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "When this card inflicts Battle Damage to your opponent: Your opponent must discard 2 random cards.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 2,
        filter: [],
      });
    },
  });
}, { name: "Goe Goe the Gallant Ninja" });
