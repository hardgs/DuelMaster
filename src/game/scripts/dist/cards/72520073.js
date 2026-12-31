// GENERATED from 72520073.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(72520073, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card is being attacked by a LIGHT monster, its DEF is halved during damage calculation only.",
    operation: (g) => {
    },
  });
}, { name: "Dark Artist" });
