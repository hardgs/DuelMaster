// GENERATED from 5130393.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(5130393, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When you take 1000 or more battle or effect damage: You can Special Summon this card from your hand.",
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
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "ATK; your opponent can choose 1 monster from their Deck, except a monster with ?",
    operation: (g) => {
    },
  });
}, { name: "Millennium Seeker" });
