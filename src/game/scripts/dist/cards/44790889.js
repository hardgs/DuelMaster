// GENERATED from 44790889.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(44790889, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If your opponent controls a card and you control no cards, you can Normal Summon this card without Tributing. If this card attacks an opponent's monster, as long as you control no Spell/Trap Cards, your opponent cannot activate any Spell/Trap Cards until the end of the Damage Step.",
    operation: (g) => {
    },
  });
}, { name: "Hammer Bounzer" });
