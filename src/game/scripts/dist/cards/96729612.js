// GENERATED from 96729612.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(96729612, (c) => {
  c.activate({
    description: "Add 1 lower ritual card from your GY to your hand.",
    condition: (g) => {
      return !(!(T(truthy(g.grave(g.player, (h) => {
        let $0, $1, $2, $3;
        return (T($3 = (T($0 = [["lower", "ritual"]].some((nm) => {
          return h.name.toLowerCase().includes(nm);
        })) ? h.isMonster() : $0)) ? (tonum((T($2 = (T($1 = truthy(h.level)) ? h.level : $1)) ? $2 : 0)) <= 7) : $3);
      })[0]))));
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: "grave",
        filter: (h) => {
          let $0, $1, $2, $3;
          return (T($3 = (T($0 = [["lower", "ritual"]].some((nm) => {
            return h.name.toLowerCase().includes(nm);
          })) ? h.isMonster() : $0)) ? (tonum((T($2 = (T($1 = truthy(h.level)) ? h.level : $1)) ? $2 : 0)) <= 7) : $3);
        },
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 card to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
        if (false) {
          g.shuffle(g.player);
        }
      }
    },
  });
}, { name: "Preparation of Rites" });
