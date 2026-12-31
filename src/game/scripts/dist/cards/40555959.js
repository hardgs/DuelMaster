// GENERATED from 40555959.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(40555959, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "phase_start",
    description: "Once per turn, if you control a face-up \"Infernity\" monster(s), you can remove from play all cards in your hand (face-down) until your next Standby Phase.",
    operation: (g) => {
    },
  });
}, { name: "Phantom Hand" });
