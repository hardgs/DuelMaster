// GENERATED from 80208323.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_matches } from '../kit.js';

export default defineCard(80208323, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    description: "When a monster you control is destroyed by battle and sent to the Graveyard, while this card is in your Graveyard: You can Special Summon this card from your Graveyard.",
    condition: (g) => {
      let $0;
      return (T($0 = (((g.event.card != null) && (g.event.card.owner === g.player)) && kit_matches({
        kind: "monster",
      }, g.event.card, g))) ? (g.freeMonsterZones(g.player) > 0) : $0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Interplanetarypurplythorny Beast" });
