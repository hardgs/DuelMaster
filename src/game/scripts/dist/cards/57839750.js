// GENERATED from 57839750.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(57839750, (c) => {
  c.trigger({
    event: "battle_destroyed",
    description: "When this card is destroyed by battle: Special Summon 1 matching monster from your Deck.",
    condition: (g) => {
      let $0, $1, $2;
      return (T($2 = truthy((T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? (g.freeMonsterZones(g.player) > 0) : $1))) ? !(!(T(truthy(g.deck(g.player, (h) => {
        let $0, $1, $2, $3, $4, $5;
        return (T($5 = ((tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "water") && h.isMonster())) ? (tonum((T($4 = (((T($2 = ((h.baseAtk != null) && h.baseAtk)) ? $2 : h.atk) != null) && (T($3 = ((h.baseAtk != null) && h.baseAtk)) ? $3 : h.atk))) ? $4 : 0)) <= 1500) : $5);
      })[0])))) : $2);
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        let $0, $1, $2, $3, $4, $5;
        return (T($5 = ((tostr((T($1 = (T($0 = truthy(h.attribute)) ? h.attribute : $0)) ? $1 : "")).toLowerCase() === "water") && h.isMonster())) ? (tonum((T($4 = (((T($2 = ((h.baseAtk != null) && h.baseAtk)) ? $2 : h.atk) != null) && (T($3 = ((h.baseAtk != null) && h.baseAtk)) ? $3 : h.atk))) ? $4 : 0)) <= 1500) : $5);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 monster from your Deck",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0], {
          position: "attack",
        });
      }
    },
  });
}, { name: "Mother Grizzly" });
