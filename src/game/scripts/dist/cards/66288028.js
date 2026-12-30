// GENERATED from 66288028.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(66288028, (c) => {
  c.continuous({
    props: ["no_battle_damage"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "You take no battle damage from attacks involving this card.",
  });
}, { name: "Fortress Warrior" });
