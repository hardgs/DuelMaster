// GENERATED from 43452193.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(43452193, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    mandatory: true,
    description: "When an opponent's monster declares an attack targeting a face-up \"Elemental HERO\" monster you control: Switch control of the opponent's attacking monster with the targeted monster you control, then calculate damage. Control of both monsters switches back during the End Phase.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: (g) => {
    },
  });
}, { name: "Mirror Gate" });
