// GENERATED from 41554273.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(41554273, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Dinomist Rush",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Special Summon 1 \"Dinomist\" monster from your Deck, and if you do, it is unaffected by other cards' effects, also destroy it during the End Phase.",
    props: ["indestructible_effect"],
  });
}, { name: "Dinomist Rush" });
