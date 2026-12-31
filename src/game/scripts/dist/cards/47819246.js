// GENERATED from 47819246.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(47819246, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 \"Super Quant\" Xyz Monster you control; equip this card to it. It gains ATK equal to its Rank x 100, also if it attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["super quant"],
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Super Quantal Mech Sword - Magnaslayer" });
