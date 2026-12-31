// GENERATED from 59951714.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(59951714, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    description: "If this card is Tributed for a Tribute Summon, during your next Standby Phase: You can Special Summon this card from your Graveyard.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = kit_self_ok(g, "card")) ? (g.event.reason === "tribute") : $0)) ? (g.freeMonsterZones(g.player) > 0) : $1);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Majiosheldon" });
