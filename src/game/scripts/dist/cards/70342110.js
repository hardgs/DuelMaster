// GENERATED from 70342110.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(70342110, (c) => {
  c.trigger({
    event: "attack_declared",
    range: ["set"],
    speed: 2,
    description: "When your opponent's monster declares an attack: banish that monster.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: (g) => {
      g.banish(g.attack.attacker);
    },
  });
}, { name: "Dimensional Prison" });
