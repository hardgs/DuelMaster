// GENERATED from 51987571.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(51987571, (c) => {
  c.continuous({
    props: ["no_battle_damage"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "You take no Battle Damage from battles involving this card.",
  });
}, { name: "Rockstone Warrior" });
