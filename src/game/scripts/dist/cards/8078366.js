// GENERATED from 8078366.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(8078366, (c) => {
  c.continuous({
    stat: {
      atk: 800,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 800 ATK while you control a face-up Fish, Sea Serpent, or Aqua-Type monster other than this card.",
  });
}, { name: "Atlantean Attack Squad" });
