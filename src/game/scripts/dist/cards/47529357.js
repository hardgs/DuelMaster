// GENERATED from 47529357.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(47529357, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Mist Body",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "The equipped monster cannot be destroyed by battle.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Mist Body" });
