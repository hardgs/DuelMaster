// GENERATED from 295517.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(295517, (c) => {
  c.continuous({
    range: ["field"],
    stat: {
      atk: 200,
    },
    appliesTo: (g, t) => {
      let $0, $1, $2;
      return (T($2 = g.monsters("both").some((h) => {
        return (h.uid === t.uid);
      })) ? (tostr((T($1 = (T($0 = truthy(t.attribute)) ? t.attribute : $0)) ? $1 : "")).toLowerCase() === "water") : $2);
    },
    description: "All water monsters gain 200 ATK.",
  });
}, { name: "A Legendary Ocean" });
