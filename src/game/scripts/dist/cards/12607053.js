// GENERATED from 12607053.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(12607053, (c) => {
  c.trigger({
    event: "attack_declared",
    range: ["set"],
    speed: 2,
    description: "When your opponent's monster declares an attack: you take no battle damage and your monsters cannot be destroyed by battle this turn.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: (g) => {
      let $0;
      g.noBattleDamage(g.player);
      $0 = g.monsters(g.player);
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        g.addProp(m, "indestructible_battle", {
          duration: "end_turn",
        });
      }
    },
  });
}, { name: "Waboku" });
