// GENERATED from 72710085.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(72710085, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "If exactly 1 monster is banished from your Graveyard (and no other cards are banished at the same time), except during the Damage Step: You can send, from your Deck to the Graveyard, 1 monster that has a different Attribute from that banished monster. You can only use the effect of \"Jewels of the Va",
    operation: (g) => {
    },
  });
}, { name: "Jewels of the Valiant" });
