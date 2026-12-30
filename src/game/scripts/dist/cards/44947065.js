// GENERATED from 44947065.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(44947065, (c) => {
  c.continuous({
    range: ["spell"],
    stat: {
      atk: (g, t) => {
        let $0, $1;
        return (-100 * tonum((T($1 = (T($0 = truthy(t.level)) ? t.level : $0)) ? $1 : 0)));
      },
    },
    appliesTo: (g, t) => {
      let $0;
      return (T($0 = g.monsters(g.opponentOf(g.player)).some((h) => {
        return (h.uid === t.uid);
      })) ? !(T(truthy(t.raw.faceDown))) : $0);
    },
    description: "Each face-up opponent monster loses 100 ATK x its own Level.",
  });
}, { name: "Burden of the Mighty" });
