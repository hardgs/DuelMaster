// GENERATED from 84569017.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(84569017, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (100 * kit_count_per(g, {
          text: "of your banished fish, sea serpent, and aqua-type monsters",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "of your banished fish, sea serpent, and aqua-type monsters",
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
    description: "This card gains 100 ATK for each of your banished Fish, Sea Serpent, and Aqua-Type monsters.",
  });
}, { name: "Spearfish Soldier" });
