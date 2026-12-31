// GENERATED from 67045745.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(67045745, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle with an opponent's monster whose original Level/Rank is lower than this card's Level.",
    props: ["indestructible_battle"],
  });
}, { name: "F.A. Sonic Meister" });
