// GENERATED from 13529466.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(13529466, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If a player's monster effect attempts to activate, none of that player's monsters can activate their effects for the rest of this turn while this card is face-up on the field. Each player can attack with only 1 monster during each Battle Phase.",
    operation: (g) => {
    },
  });
}, { name: "Invoked Caliga" });
