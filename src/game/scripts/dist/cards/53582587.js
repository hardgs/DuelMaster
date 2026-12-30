// GENERATED from 53582587.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(53582587, (c) => {
  c.trigger({
    event: "summoned",
    range: ["set"],
    speed: 2,
    description: "When a monster is summoned: destroy all monsters on the field.",
    operation: (g) => {
      g.destroy(g.cards({
        player: "both",
        location: "monster",
      }));
    },
  });
}, { name: "Torrential Tribute" });
