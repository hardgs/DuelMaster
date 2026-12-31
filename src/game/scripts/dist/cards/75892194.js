// GENERATED from 75892194.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(75892194, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control no monsters, or all monsters you control are EARTH Machine monsters, you can Normal Summon this card without Tributing.",
    condition: (g) => {
      return (len(g.monsters(g.player)) === 0);
    },
    operation: (g) => {
    },
  });
  c.quick({
    range: ["monster", "hand"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a Spell/Trap Card or effect (Quick Effect): You can send to the GY, 1 Machine monster from your hand or face-up field, or 1 \"Ancient Gear Golem\" from your Deck; negate that effect.",
    condition: (g) => {
      return ((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isSpell());
    },
    operation: (g) => {
    },
  });
}, { name: "Ancient Gear Dragon" });
