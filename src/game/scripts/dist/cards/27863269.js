// GENERATED from 27863269.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(27863269, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Rocket Pilder",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "While the equipped monster is attacking, it cannot be destroyed by battle. At the end of the Damage Step, if the equipped monster attacked: The attack target loses ATK equal to the ATK of the equipped monster, until the End Phase.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Rocket Pilder" });
