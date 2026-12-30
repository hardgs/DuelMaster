// GENERATED from 77205367.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(77205367, (c) => {
  c.continuous({
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card cannot be destroyed by battle, also all battle damage you take from battles involving this card is also inflicted to your opponent.",
  });
}, { name: "Number C96: Dark Storm" });
