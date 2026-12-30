// GENERATED from 70083723.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(70083723, (c) => {
  c.continuous({
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card cannot be destroyed by battle with a monster that has 2000 or more ATK.",
  });
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "\"naturia\" monster in your graveyard",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "\"naturia\" monster in your graveyard",
        }));
      },
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 200 ATK for each \"Naturia\" monster in your Graveyard.",
  });
}, { name: "Naturia Dragonfly" });
