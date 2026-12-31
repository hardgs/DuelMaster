// GENERATED from 77859858.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(77859858, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "phase_start",
    description: "If either player has no cards in their hand at the start of their Draw Phase, they can draw 1 more card in addition to their normal draw. This card's controller loses 700 Life Points during their End Phase. (If less than 700, they become 0 instead.) When this face-up card is removed from the field, ",
    operation: (g) => {
    },
  });
}, { name: "Destructive Draw" });
