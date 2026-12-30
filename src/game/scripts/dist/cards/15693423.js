// GENERATED from 15693423.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(15693423, (c) => {
  c.trigger({
    event: "battle_end",
    speed: 2,
    description: "At the end of the Battle Phase: your opponent banishes cards face-down until they control the same number as you.",
    condition: (g) => {
      return (len(g.cards({
        player: g.opponentOf(g.player),
        location: ["monster", "spell", "field"],
      })) > len(g.cards({
        player: g.player,
        location: ["monster", "spell", "field"],
      })));
    },
    operation: (g) => {
      let mine = len(g.cards({
        player: g.player,
        location: ["monster", "spell", "field"],
      }));
      let pool = g.cards({
        player: g.opponentOf(g.player),
        location: ["monster", "spell", "field"],
      }).sort((a, b) => {
        return (b.atk - a.atk);
      });
      while ((len(pool) > mine)) {
        g.banish(pool[0], {
          faceDown: true,
        });
        pool = pool.slice(1);
      }
    },
  });
}, { name: "Evenly Matched" });
