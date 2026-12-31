// GENERATED from 65743242.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(65743242, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    mandatory: true,
    description: "When an opponent's monster declares an attack: You choose the target of the attack.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: (g) => {
    },
  });
}, { name: "Call of the Earthbound" });
