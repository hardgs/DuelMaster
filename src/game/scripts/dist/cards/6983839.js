// GENERATED from 6983839.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, idx, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(6983839, (c) => {
  c.quick({
    description: "Detach 1 material (Quick Effect): target 1 Spell/Trap on the field; destroy it.",
    condition: (g) => {
      let $0, $1, $2, $3, $4, $5;
      return ((len((T($5 = (T($4 = truthy((T($1 = truthy((T($0 = truthy(g.card)) ? g.card.raw : $0))) ? g.card.raw.materials : $1))) ? (T($3 = truthy((T($2 = truthy(g.card)) ? g.card.raw : $2))) ? g.card.raw.materials : $3) : $4)) ? $5 : [])) >= 1) && (len(g.spellTraps("both")) > 0));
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
      let pool = g.spellTraps("both");
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Destroy 1 Spell/Trap",
      });
      if (T(truthy(len(ts)))) {
        g.destroy(ts);
      }
    },
  });
}, { name: "Tornado Dragon" });
