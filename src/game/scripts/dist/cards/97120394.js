// GENERATED from 97120394.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(97120394, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 2,
    event: "phase_start",
    mandatory: true,
    description: "At the start of the Battle Phase: For the rest of this turn after this card resolves, Spell/Trap Cards, and their effects, cannot be activated. Cards and effects cannot be activated in response to this card's activation.",
    condition: (g) => {
      return (((g.phase === "battle") || (("battle" === "main1") && (g.phase === "main2"))) && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Anti-Magic Arrows" });
