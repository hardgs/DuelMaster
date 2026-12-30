// GENERATED from 53129443.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(53129443, (c) => {
  c.activate({
    description: "Destroy all monsters on the field.",
    condition: (g) => {
      return (len(g.cards({
        player: "both",
        location: "monster",
      })) > 0);
    },
    operation: (g) => {
      g.destroy(g.cards({
        player: "both",
        location: "monster",
      }));
    },
  });
}, { name: "Dark Hole" });
