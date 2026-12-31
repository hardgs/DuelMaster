// GENERATED from 23971061.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(23971061, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by monster effects, except Link Monsters' effects, and cannot be destroyed by battle, except by battle with a Link Monster.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        isLink: true,
      }, t, g);
    },
  });
}, { name: "Doublebyte Dragon" });
