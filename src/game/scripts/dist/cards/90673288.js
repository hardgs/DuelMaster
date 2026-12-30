// GENERATED from 90673288.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(90673288, (c) => {
  c.continuous({
    stat: {
      atk: (g) => {
        return (-100 * len(g.grave(g.player).filter((h) => {
          return h.isSpell();
        })));
      },
      def: (g) => {
        return (-100 * len(g.grave(g.player).filter((h) => {
          return h.isSpell();
        })));
      },
    },
    appliesTo: (g, t) => {
      return g.monsters(g.opponentOf(g.player)).some((h) => {
        return (h.uid === t.uid);
      });
    },
    description: "Opponent monsters lose 100 ATK/DEF for each Spell in your GY.",
  });
}, { name: "Sky Striker Ace - Shizuku" });
