// GENERATED from 12067160.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(12067160, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle or monster effects, while this card points to no monsters.",
    props: ["indestructible_battle"],
  });
}, { name: "Gorgon of Zilofthonia" });
