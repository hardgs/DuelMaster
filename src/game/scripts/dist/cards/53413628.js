// GENERATED from 53413628.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(53413628, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle or your opponent's card effects, while this card points to a monster.",
    props: ["indestructible_battle"],
  });
}, { name: "Code Talker" });
