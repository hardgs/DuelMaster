// GENERATED from 39972129.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39972129, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can detach 1 Xyz Material from this card; Special Summon 1 \"Kagemusha Raccoon Token\" (Beast-Type/EARTH/Level 1/ATK ?/DEF 0).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Kagemusha Raccoon",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "EARTH",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Your choice, if tied.) While you control another Beast-Type monster, this card cannot be destroyed by battle or card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
  });
}, { name: "Number 64: Ronin Raccoon Sandayu" });
