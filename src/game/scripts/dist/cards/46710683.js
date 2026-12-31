// GENERATED from 46710683.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(46710683, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "destroyed",
    description: "If this card on the field is destroyed and sent to the Graveyard: Reduce the next battle damage you would take this turn to 0.",
    operation: (g) => {
    },
  });
}, { name: "Blackwing - Mistral the Silver Shield" });
