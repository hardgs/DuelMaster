// GENERATED from 14513016.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(14513016, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "After you Normal Summon this card, you can Normal Summon 1 \"Ritual Beast\" monster during your Main Phase this turn, in addition to your Normal Summon/Set. (You can only gain this effect once per turn.) You can only Special Summon \"Ritual Beast Tamer Elder(s)\" once per turn.",
    operation: (g) => {
    },
  });
}, { name: "Ritual Beast Tamer Elder" });
