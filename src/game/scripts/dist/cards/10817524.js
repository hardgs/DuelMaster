// GENERATED from 10817524.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(10817524, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by battle, except by battle with a Normal Monster, and is unaffected by other monsters' effects.",
    props: ["indestructible_battle"],
  });
}, { name: "First of the Dragons" });
