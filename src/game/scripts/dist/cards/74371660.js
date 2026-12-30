// GENERATED from 74371660.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(74371660, (c) => {
  c.continuous({
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      let $0, $1, $2, $3, $4, $5, $6, $7, $8, $9;
      return (T($9 = (T($2 = g.monsters(g.opponentOf(g.player)).some((h) => {
        return (h.uid === t.uid);
      })) ? (tonum((T($1 = (T($0 = truthy(t.level)) ? t.level : $0)) ? $1 : 0)) >= 5) : $2)) ? (len((T($8 = (T($7 = truthy((T($4 = truthy((T($3 = truthy(g.card)) ? g.card.raw : $3))) ? g.card.raw.materials : $4))) ? (T($6 = truthy((T($5 = truthy(g.card)) ? g.card.raw : $5))) ? g.card.raw.materials : $6) : $7)) ? $8 : [])) > 0) : $9);
    },
    description: "While this card has material: Level 5+ opponent monsters cannot attack.",
  });
}, { name: "Mermail Abyssgaios" });
