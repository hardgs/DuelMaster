// GENERATED from 39767432.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(39767432, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When this card or your monster this card points to inflicts battle damage to your opponent: You can gain that much LP. If a player gains LP, even during the Damage Step: You can make each player take 1000 damage. You can only use each effect of \"Sorcerer of Sebek\" once per turn.",
    operation: (g) => {
    },
  });
}, { name: "Sorcerer of Sebek" });
