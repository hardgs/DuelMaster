// GENERATED from 16051717.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(16051717, (c) => {
  c.ignition({
    description: "Destroy up to 2 cards your opponent controls (up to the number of other Blackwings you control).",
    condition: (g) => {
      return (len(g.cards({
        player: g.opponentOf(g.player),
        location: ["monster", "spell", "field"],
      })) > 0);
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let k = Math.min(2, len(g.monsters(g.player).filter((h) => {
        let $0;
        return (T($0 = h.name.toLowerCase().includes("blackwing")) ? (h.uid !== g.card.uid) : $0);
      })));
      if ((k < 1)) {
        return;
      }
      let pool = g.cards({
        player: g.opponentOf(g.player),
        location: ["monster", "spell", "field"],
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: k,
        title: ("Destroy up to " + k + " opponent card(s)"),
      });
      if (T(truthy(len(ts)))) {
        g.destroy(ts);
      }
    },
  });
}, { name: "Assault Blackwing - Raikiri the Rain Shower" });
