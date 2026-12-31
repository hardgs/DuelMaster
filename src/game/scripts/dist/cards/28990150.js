// GENERATED from 28990150.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(28990150, (c) => {
  c.continuous({
    range: ["monster"],
    description: "During the turn this card was Normal Summoned, neither player can activate Trap Cards while this card is face-up on the field.",
    props: ["negate_traps"],
  });
}, { name: "Photon Cerberus" });
