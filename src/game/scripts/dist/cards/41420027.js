// GENERATED from 41420027.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(41420027, (c) => {
  c.trigger({
    event: "summoned",
    speed: 3,
    description: "When a monster(s) would be Summoned, OR a Spell/Trap Card is activated: Pay half your LP; negate the Summon or activation, and if you do, destroy that card.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.controller !== g.player) : $0);
    },
    cost: (g) => {
      let p = Math.floor((g.lp(g.player) / 2));
      if ((p < 1)) {
        return false;
      }
      g.damage(g.player, p, {
        reason: "cost",
      });
    },
    operation: (g) => {
      if (T(truthy(g.eventCard))) {
        g.destroy(g.eventCard);
      }
    },
  });
}, { name: "Solemn Judgment" });
