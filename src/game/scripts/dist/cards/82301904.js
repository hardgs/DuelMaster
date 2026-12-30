// GENERATED from 82301904.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(82301904, (c) => {
  c.ignition({
    range: ["hand"],
    description: "Cannot be Normal Summoned/Set. Must be Special Summoned (from your hand) by banishing 1 LIGHT and 1 DARK monster from your GY. Once per turn: You can pay 1000 LP; send as many cards in both players' hands and on the field as possible to the GY, then inflict 300 damage to your opponent for each card sent to the opponent's GY by this effect. You cannot activate other cards or effects during the turn you activate this card's effect.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
}, { name: "Chaos Emperor Dragon - Envoy of the End" });
