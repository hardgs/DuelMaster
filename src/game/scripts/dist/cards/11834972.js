// GENERATED from 11834972.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(11834972, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "\"laval\" monster sent to the graveyard to activate this effect",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "\"laval\" monster sent to the graveyard to activate this effect",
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
    description: "this card gains 200 ATK for each \"Laval\" monster sent to the Graveyard to activate this effect.",
  });
}, { name: "Laval Blaster" });
