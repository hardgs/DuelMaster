// GENERATED from 64268668.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(64268668, (c) => {
  c.continuous({
    range: ["monster"],
    description: "By discarding this card from your hand to the Graveyard, negate 1 battle involving a \"Cyber Ogre\" on your side of the field, and it gains 2000 ATK until the end of its next battle.",
    stat: {
      atk: 2000,
    },
  });
}, { name: "Cyber Ogre" });
