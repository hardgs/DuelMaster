// GENERATED from 29343734.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(29343734, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "monster your opponent controls that shares an attribute with this card",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "monster your opponent controls that shares an attribute with this card",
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
    description: "This card gains 300 ATK for each monster your opponent controls that shares an Attribute with this card.",
  });
}, { name: "Elemental HERO Electrum" });
