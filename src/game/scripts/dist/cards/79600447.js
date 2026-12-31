// GENERATED from 79600447.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(79600447, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "While you control a \"Memento\" monster, your opponent's monsters that can attack must attack the \"Memento\" monster you control with the highest ATK (their choice, if tied). When your opponent activates a monster effect on the field (except during the Damage Step): You can target 1 \"Mementoal Tecuhtli",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          names: ["mementoal tecuhtlica - combined creation"],
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Mementotlan Cranium Burst" });
