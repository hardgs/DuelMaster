// GENERATED from 31980955.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(31980955, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate this card at the start of your Main Phase 1, if you control no monsters. If any player Normal Summons/Sets a monster, that player cannot Special Summon that turn. If any player Special Summons a monster, that player cannot Normal Summon/Set that turn.",
    operation: (g) => {
    },
  });
}, { name: "Quiet Life" });
