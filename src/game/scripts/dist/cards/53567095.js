// GENERATED from 53567095.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(53567095, (c) => {
  c.activate({
    speed: 2,
    description: "Tribute 1 winged beast monster, then target 1 card on the field; destroy it.",
    condition: (g) => {
      let $0;
      return (T($0 = g.monsters(g.player).some((h) => {
        let $0, $1;
        return (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "winged beast");
      })) ? (len(g.cards({
        player: "both",
        location: ["monster", "spell", "field"],
      })) > 0) : $0);
    },
    operation: async (g) => {
      let trib = g.monsters(g.player).filter((h) => {
        let $0, $1;
        return (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "winged beast");
      });
      if (!(T(truthy(len(trib))))) {
        return;
      }
      let tt = await g.selectCards({
        from: trib,
        min: 1,
        max: 1,
        title: "Tribute 1 winged beast monster",
      });
      if (!(T(truthy(len(tt))))) {
        return;
      }
      g.sendToGrave(tt[0], {
        reason: "tribute",
      });
      let pool = g.cards({
        player: "both",
        location: ["monster", "spell", "field"],
      }).filter((h) => {
        return (h.uid !== g.card.uid);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Destroy 1 card on the field",
      });
      if (T(truthy(len(ts)))) {
        g.destroy(ts);
      }
    },
  });
}, { name: "Icarus Attack" });
