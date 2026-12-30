// GENERATED from 14315573.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(14315573, (c) => {
  c.trigger({
    event: "attack_declared",
    range: ["set"],
    speed: 3,
    description: "When your opponent's monster declares an attack: negate the attack.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: (g) => {
      g.negateAttack();
    },
  });
}, { name: "Negate Attack" });
