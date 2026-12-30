// GENERATED from 48739166.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, idx, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(48739166, (c) => {
  c.ignition({
    description: "Detach 2 material(s): target 1 Special Summoned opponent monster in Attack Position; attach it to this card as material.",
    condition: (g) => {
      let $0, $1, $2, $3, $4, $5;
      return ((len((T($5 = (T($4 = truthy((T($1 = truthy((T($0 = truthy(g.card)) ? g.card.raw : $0))) ? g.card.raw.materials : $1))) ? (T($3 = truthy((T($2 = truthy(g.card)) ? g.card.raw : $2))) ? g.card.raw.materials : $3) : $4)) ? $5 : [])) >= 2) && (len(g.monsters(g.opponentOf(g.player)).filter((h) => {
        let $0;
        return (T($0 = h.inAttackPosition()) ? (h.raw.summonedTurn != null) : $0);
      })) > 0));
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let $0, $1, $2, $3, $4, $5, $6, $7, $8, $9, $10;
      let mats = (T($5 = (T($4 = truthy((T($1 = truthy((T($0 = truthy(g.card)) ? g.card.raw : $0))) ? g.card.raw.materials : $1))) ? (T($3 = truthy((T($2 = truthy(g.card)) ? g.card.raw : $2))) ? g.card.raw.materials : $3) : $4)) ? $5 : []).map((id) => {
        return g.find(id);
      }).filter((el_1) => {
        return truthy(el_1);
      });
      if ((len(mats) < 2)) {
        return;
      }
      $6 = 2;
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
      let pool = g.monsters(g.opponentOf(g.player)).filter((h) => {
        return h.inAttackPosition();
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Attach 1 opponent monster as material",
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      g.sendToGrave(ts[0]);
      g.card.raw.materials = aconcat((T($10 = (T($9 = truthy(g.card.raw.materials)) ? g.card.raw.materials : $9)) ? $10 : []), [ts[0].raw.instanceId]);
      g.log(("" + ts[0].name + " was attached as material."));
    },
  });
}, { name: "Number 101: Silent Honor ARK" });
