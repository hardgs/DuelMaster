// GENERATED from 80117527.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, idx, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(80117527, (c) => {
  c.ignition({
    description: "Detach 1 material(s): target 1 opponent monster; it cannot attack or change its battle position until the end of the turn (control-change approximation).",
    condition: (g) => {
      let $0, $1, $2, $3, $4, $5;
      return ((len((T($5 = (T($4 = truthy((T($1 = truthy((T($0 = truthy(g.card)) ? g.card.raw : $0))) ? g.card.raw.materials : $1))) ? (T($3 = truthy((T($2 = truthy(g.card)) ? g.card.raw : $2))) ? g.card.raw.materials : $3) : $4)) ? $5 : [])) >= 1) && (len(g.monsters(g.opponentOf(g.player))) > 0));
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
      let pool = g.monsters(g.opponentOf(g.player));
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Target 1 opponent monster",
      });
      if (T(truthy(len(ts)))) {
        g.addProp(ts[0], "cannot_attack", {
          duration: "end_turn",
        });
        g.addProp(ts[0], "cannot_change_position", {
          duration: "end_turn",
        });
        g.log("Control change is approximated: the monster cannot attack or change position this turn.");
      }
    },
  });
}, { name: "Number 11: Big Eye" });
