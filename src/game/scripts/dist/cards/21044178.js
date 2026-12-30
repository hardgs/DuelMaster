// GENERATED from 21044178.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(21044178, (c) => {
  c.continuous({
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      let $0, $1, $2, $3, $4, $5, $6, $7;
      if (!(T(g.monsters("both").some((h) => {
        return (h.uid === t.uid);
      })))) {
        return false;
      }
      if ((tostr((T($1 = (T($0 = truthy(t.attribute)) ? t.attribute : $0)) ? $1 : "")).toLowerCase() !== "water")) {
        return false;
      }
      let mats = (T($7 = (T($6 = truthy((T($3 = truthy((T($2 = truthy(g.card)) ? g.card.raw : $2))) ? g.card.raw.materials : $3))) ? (T($5 = truthy((T($4 = truthy(g.card)) ? g.card.raw : $4))) ? g.card.raw.materials : $5) : $6)) ? $7 : []).map((id) => {
        return g.find(id);
      }).filter((el_1) => {
        return truthy(el_1);
      });
      return mats.some((m) => {
        let $0, $1, $2, $3, $4, $5, $6, $7, $8, $9;
        return (tostr((T($9 = (T($8 = truthy((T($3 = (T($2 = truthy((T($0 = truthy(m.raw)) ? m.raw.attribute : $0))) ? (T($1 = truthy(m.raw)) ? m.raw.attribute : $1) : $2)) ? $3 : m.attribute))) ? (T($7 = (T($6 = truthy((T($4 = truthy(m.raw)) ? m.raw.attribute : $4))) ? (T($5 = truthy(m.raw)) ? m.raw.attribute : $5) : $6)) ? $7 : m.attribute) : $8)) ? $9 : "")).toLowerCase() === "water");
      });
    },
    description: "While this card has a material attached that was originally WATER, all WATER monsters you control gain 500 ATK.",
  });
}, { name: "Abyss Dweller" });
