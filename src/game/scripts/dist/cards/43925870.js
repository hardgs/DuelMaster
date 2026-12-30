// GENERATED from 43925870.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(43925870, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "face-down spell and trap card on the field",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "face-down spell and trap card on the field",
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
    description: "This card gains 300 ATK for each face-down Spell and Trap Card on the field.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can send 1 card from your hand to the Graveyard to select and destroy 1 face-down Spell or Trap Card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Windmill Genex" });
