// GENERATED from 13023431.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13023431, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by your opponent's activated effects, during the Main Phase only.",
    props: ["indestructible_effect"],
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When another EARTH Warrior monster you control destroys an opponent's monster by battle: You can Special Summon 1 EARTH Warrior monster from your GY or banishment.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "banished"],
          filter: {
            race: "Warrior",
            attribute: "EARTH",
            kind: "monster",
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
}, { name: "Chevreuil, Hunting Scout of the Deep Forest" });
