// GENERATED from 39512984.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len } from '../../../scripting/lua-rt.js';

export default defineCard(39512984, (c) => {
  c.continuous({
    stat: {
      atk: (g) => {
        return (len(g.grave(g.player).filter((h) => {
          let $0;
          return (T($0 = h.name.toLowerCase().includes("gem-")) ? $0 : h.name.toLowerCase().includes("gem-"));
        })) * 100);
      },
    },
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "Gains 100 ATK for each \"gem-\" monster in your GY.",
  });
}, { name: "Gem-Knight Master Diamond" });
