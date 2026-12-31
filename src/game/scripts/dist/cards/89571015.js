// GENERATED from 89571015.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(89571015, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by monster effects activated in the Extra Monster Zone.",
    props: ["indestructible_effect"],
  });
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle with monsters in the Extra Monster Zone.",
    props: ["indestructible_battle"],
  });
}, { name: "Storm Cipher" });
