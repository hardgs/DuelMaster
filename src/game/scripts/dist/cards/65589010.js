// GENERATED from 65589010.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(65589010, (c) => {
  c.continuous({
    range: ["field"],
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      let $0, $1, $2, $3, $4, $5;
      return (T($5 = g.monsters("both").some((h) => {
        return (h.uid === t.uid);
      })) ? (T($4 = tostr((T($1 = (T($0 = truthy(t.name)) ? t.name : $0)) ? $1 : "")).toLowerCase().includes("dogmatika")) ? $4 : (tostr((T($3 = (T($2 = truthy(t.race)) ? t.race : $2)) ? $3 : "")).toLowerCase() === "dogmatika")) : $5);
    },
    description: "dogmatika monsters cannot be targeted with card effects.",
  });
}, { name: "Dogmatika Nation" });
