// GENERATED from 76714458.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(76714458, (c) => {
  c.quick({
    range: ["hand", "set"],
    speed: 3,
    description: "When your opponent activates a card or effect that would inflict effect damage to you: Your opponent takes the effect damage from that card or effect, instead.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
    operation: (g) => {
    },
  });
}, { name: "Spell of Pain" });
