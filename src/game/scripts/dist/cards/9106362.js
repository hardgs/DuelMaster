// GENERATED from 9106362.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(9106362, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "attack_declared",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when an opponent's monster declares a direct attack: You can activate this effect; you take no battle damage from that battle (even if this card leaves the field).",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: (g) => {
    },
  });
}, { name: "Performapal Gongato" });
