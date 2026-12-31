// GENERATED from 20735371.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(20735371, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During damage calculation, if your monster is attacked: Your battling monster cannot be destroyed by that battle, also if you take battle damage from that battle, your opponent takes effect damage equal to double that amount. You can only apply this effect of \"Bye Bye Damage\" once per turn.",
    operation: (g) => {
    },
  });
}, { name: "Bye Bye Damage" });
