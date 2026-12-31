// GENERATED from 30822527.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(30822527, (c) => {
  c.continuous({
    range: ["monster"],
    description: "During your Battle Phase, if a monster this card points to is destroyed by battle or sent to the GY: This card can make a second attack during each Battle Phase this turn.",
    props: ["attack_twice"],
  });
}, { name: "Decode Talker Extended" });
