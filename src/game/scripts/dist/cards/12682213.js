// GENERATED from 12682213.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(12682213, (c) => {
  c.activate({
    speed: 3,
    description: "When a Spell/Trap Card, or monster effect, is activated on the field: Pay half your LP; negate the activation, and if you do, destroy that card, then destroy any other cards in the same column the destroyed card was in, that are in the Monster Zones or Spell & Trap Zones.",
    condition: (g) => {
      return ((!(!(T(truthy(g.chainLink)))) && (g.chainLink.player !== g.player)) && g.chainLink.card.isMonster());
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
      g.negate(g.chainLink, {
        destroy: true,
      });
    },
  });
}, { name: "Iron Thunder" });
