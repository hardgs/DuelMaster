// GENERATED from 28124263.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28124263, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "● While in Attack Position: When this card is destroyed by battle, you can Special Summon 1 Level 4 or lower \"Morphtronic\" monster from your hand or Graveyard, except \"Morphtronic Cameran\". ● While in Defense Position: \"Morphtronic\" monsters on the field cannot be targeted by effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            names: ["morphtronic"],
            kind: "monster",
            levelMax: 4,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Morphtronic Cameran" });
