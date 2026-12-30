// GENERATED from 39507162.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len } from '../../../scripting/lua-rt.js';

export default defineCard(39507162, (c) => {
  c.continuous({
    stat: {
      atk: (g) => {
        let $0;
        return (T($0 = ((len(g.hand(g.player)) <= 1) && 400)) ? $0 : 0);
      },
    },
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "Gains 400 ATK while you have 1 or less cards in your hand.",
  });
}, { name: "Blade Knight" });
