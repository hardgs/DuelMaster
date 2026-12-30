// GENERATED from 85742772.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(85742772, (c) => {
  c.continuous({
    range: ["spell"],
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      let $0, $1;
      return (tonum((T($1 = (T($0 = truthy(t.level)) ? t.level : $0)) ? $1 : 0)) >= 4);
    },
    description: "Level 4 or higher monsters cannot attack.",
  });
}, { name: "Gravity Bind" });
