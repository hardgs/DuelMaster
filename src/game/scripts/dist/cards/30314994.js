// GENERATED from 30314994.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(30314994, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This monster gets the following effect(s) while there is a monster(s) with the following Attribute(s) on the field: ● FIRE: This card gains 500 ATK.",
    stat: {
      atk: 500,
    },
  });
}, { name: "Element Dragon" });
