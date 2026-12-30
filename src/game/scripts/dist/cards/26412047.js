// GENERATED from 26412047.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(26412047, (c) => {
  const attackers = (g) => {
    return g.cards({
      player: "both",
      location: "monster",
      filter: (x) => {
        return (x.position === "attack");
      },
    });
  };
  c.activate({
    description: "Destroy the Attack Position monster on the field with the highest ATK.",
    condition: (g) => {
      return (len(attackers(g)) > 0);
    },
    operation: (g) => {
      let $0;
      let best = null;
      $0 = attackers(g);
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const m = $0[$i3];
        if (((best == null) || (m.atk > best.atk))) {
          best = m;
        }
      }
      if ((best != null && best !== false)) {
        g.destroy(best);
      }
    },
  });
}, { name: "Hammer Shot" });
