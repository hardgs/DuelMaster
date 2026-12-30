// GENERATED from 38517737.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(38517737, (c) => {
  c.ignition({
    range: ["hand"],
    description: "Cannot be Normal Summoned/Set. Must first be Special Summoned (from your hand) by revealing \"Blue-Eyes White Dragon\" in your hand. You can only Special Summon \"Blue-Eyes Alternative White Dragon\" once per turn this way. This card's name becomes \"Blue-Eyes White Dragon\" while it is on the field or in the Graveyard. Once per turn: You can target 1 monster your opponent controls; destroy it. This card cannot attack the turn this effect is activated.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
}, { name: "Blue-Eyes Alternative White Dragon" });
