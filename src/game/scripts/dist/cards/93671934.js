// GENERATED from 93671934.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(93671934, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time a player equips an Equip Spell Card, increase the Life Points of the controller of that Equip Spell Card by 1000 points. Each time an Equip Spell Card is removed from the field, the controller of that Equip Spell Card takes 1000 points of damage.",
    operation: (g) => {
    },
  });
}, { name: "Morale Boost" });
