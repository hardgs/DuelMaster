// GENERATED from 6659193.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(6659193, (c) => {
  c.continuous({
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by battle or card effects while it has material.",
  });
}, { name: "Performage Trapeze High Magician" });
