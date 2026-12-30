// GENERATED from 40640057.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(40640057, (c) => {
  c.trigger({
    event: "attack_declared",
    range: ["hand"],
    speed: 2,
    description: "During damage calculation, if your opponent's monster attacks (Quick Effect): You can discard this card; you take no battle damage from that battle.",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.controller !== g.player) : $0);
    },
    operation: (g) => {
      g.noBattleDamage(g.player);
    },
  });
}, { name: "Kuriboh" });
