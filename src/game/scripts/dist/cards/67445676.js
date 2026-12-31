// GENERATED from 67445676.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(67445676, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    description: "If this card is sent to the Graveyard by the effect of \"Acorno\": You can Special Summon this card from the Graveyard.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? (g.freeMonsterZones(g.player) > 0) : $0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Pinecono" });
