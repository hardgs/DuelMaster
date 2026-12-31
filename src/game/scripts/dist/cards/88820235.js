// GENERATED from 88820235.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(88820235, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each \"Elemental HERO\" card in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["elemental hero"],
          },
        }, g)));
      },
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
}, { name: "Elemental HERO Shining Phoenix Enforcer" });
