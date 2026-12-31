// GENERATED from 12307878.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(12307878, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each card your opponent controls.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "opponent",
          where: "field",
          filter: [],
        }, g)));
      },
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props: ["piercing"],
  });
}, { name: "Invoked Purgatrio" });
