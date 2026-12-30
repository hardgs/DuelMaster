// GENERATED from 44095762.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(44095762, (c) => {
  c.trigger({
    event: "attack_declared",
    range: ["set"],
    speed: 2,
    description: "When your opponent's monster declares an attack: destroy all your opponent's Attack Position monsters.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: (g) => {
      g.destroy(g.monsters(g.opponent, (x) => {
        return (x.position === "attack");
      }));
    },
  });
}, { name: "Mirror Force" });
