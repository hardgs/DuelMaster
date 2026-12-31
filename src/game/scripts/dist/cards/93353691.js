// GENERATED from 93353691.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93353691, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by battle when attacked by a monster with higher ATK.",
    props: ["indestructible_battle"],
  });
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "After damage calculation, if this card was attacked by a monster with higher ATK: Destroy the opponent's monster it battled.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Driven Daredevil" });
