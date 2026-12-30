// GENERATED from 98069388.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(98069388, (c) => {
  c.trigger({
    event: "summoned",
    speed: 3,
    description: "When a monster(s) would be Summoned: Tribute 1 monster; negate the Summon, and if you do, destroy that monster(s).",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.controller !== g.player) : $0);
    },
    operation: (g) => {
      if (T(truthy(g.eventCard))) {
        g.destroy(g.eventCard);
      }
    },
  });
}, { name: "Horn of Heaven" });
