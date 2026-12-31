// GENERATED from 69408987.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(69408987, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "attack_declared",
    mandatory: true,
    description: "If a monster declares an attack, it is changed to Defense Position at the end of the Damage Step. It cannot change its battle position until the End Phase of its controller's next turn, while this card remains on the field.",
    condition: (g) => {
      return (g.attack != null);
    },
    operation: (g) => {
    },
  });
}, { name: "Spider Web" });
