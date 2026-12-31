// GENERATED from 20773176.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(20773176, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "While this card is in your hand or Graveyard, if a face-up \"Nekroz\" or \"Zefra\" card(s), except \"Zefraxa, Flame Beast of the Nekroz\", is destroyed by battle or card effect while in your Monster Zone or Pendulum Zone: You can Special Summon this card.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Zefraxa, Flame Beast of the Nekroz" });
