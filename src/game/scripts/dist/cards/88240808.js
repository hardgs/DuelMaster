// GENERATED from 88240808.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(88240808, (c) => {
  c.trigger({
    event: "damage_dealt",
    description: "If this card inflicts battle damage to your opponent: apply its bonus.",
    condition: (g) => {
      let $0, $1, $2, $3, $4, $5;
      return (T($5 = (T($2 = truthy(((g.event.by === g.card.uid) || (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0)))) ? ((g.event.by === g.card.uid) || (T($1 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $1)) : $2)) ? $5 : (T($4 = truthy((T($3 = truthy(g.attack)) ? g.attack.attacker : $3))) ? (g.attack.attacker.uid === g.card.uid) : $4));
    },
    operation: (g) => {
      let gs = g.grave(g.opponentOf(g.player)).filter((h) => {
        return h.isMonster();
      }).slice(0, 2);
      if (T(truthy(len(gs)))) {
        g.banish(gs);
      }
    },
  });
}, { name: "Kycoo the Ghost Destroyer" });
