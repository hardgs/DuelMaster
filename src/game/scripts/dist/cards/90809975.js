// GENERATED from 90809975.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, idx, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(90809975, (c) => {
  c.ignition({
    description: "Detach 1 material (during your Standby Phase approximation): Special Summon 1 matching monster from your Deck.",
    condition: (g) => {
      let $0, $1, $2, $3, $4, $5;
      return ((len((T($5 = (T($4 = truthy((T($1 = truthy((T($0 = truthy(g.card)) ? g.card.raw : $0))) ? g.card.raw.materials : $1))) ? (T($3 = truthy((T($2 = truthy(g.card)) ? g.card.raw : $2))) ? g.card.raw.materials : $3) : $4)) ? $5 : [])) >= 1) && (g.freeMonsterZones(g.player) > 0));
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let $0, $1, $2, $3, $4, $5, $6, $7, $8;
      let mats = (T($5 = (T($4 = truthy((T($1 = truthy((T($0 = truthy(g.card)) ? g.card.raw : $0))) ? g.card.raw.materials : $1))) ? (T($3 = truthy((T($2 = truthy(g.card)) ? g.card.raw : $2))) ? g.card.raw.materials : $3) : $4)) ? $5 : []).map((id) => {
        return g.find(id);
      }).filter((el_1) => {
        return truthy(el_1);
      });
      if ((len(mats) < 1)) {
        return;
      }
      $6 = 1;
      for (let i = 1; i <= $6; i += 1) {
        let mat = idx(mats, i);
        if (!(T(truthy(mat)))) {
          break;
        }
        g.card.raw.materials = (T($8 = (T($7 = truthy(g.card.raw.materials)) ? g.card.raw.materials : $7)) ? $8 : []).filter((id) => {
          return (id !== mat.raw.instanceId);
        });
        g.sendToGrave(mat);
      }
      let pool = g.deck(g.player).filter((h) => {
        let $0, $1, $2;
        return (T($2 = h.isMonster()) ? (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "aqua") : $2);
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
          position: "defense",
        });
      }
    },
  });
}, { name: "Toadally Awesome" });
