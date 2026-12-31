// GENERATED from 98259197.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(98259197, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Ojamuscle",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "(This card is always treated as a \"Ojama\" card.)\nSelect 1 face-up \"Ojama King\". Destroy all \"Ojama\" monsters on the field, except the selected \"Ojama King\". It gains 1000 ATK for each monster destroyed this way.",
    stat: {
      atk: (g, t) => {
        return (1000 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Ojamuscle" });
