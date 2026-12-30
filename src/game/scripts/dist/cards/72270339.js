// GENERATED from 72270339.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(72270339, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by sending 1 card from your hand or field to the GY. You can only Special Summon \"Diabellstar the Black Witch\" once per turn this way. You can only use each of the following effects of \"Diabellstar the Black Witch\" once per turn. If this card is Normal or Special Summoned: You can Set 1 \"Sinful Spoils\" Spell/Trap directly from your Deck. During your opponent's turn, if this card is sent from its owner's hand or field to the GY: You can send 1 card from your hand or field to the GY, and if you do, Special Summon this card.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && ((len(g.hand(g.player)) + len(g.cards({
        player: g.player,
        location: ["monster", "spell"],
      }))) > 0));
    },
    cost: async (g) => {
      let pool = aconcat(g.hand(g.player), g.cards({
        player: g.player,
        location: ["monster", "spell"],
      }));
      if (!(T(truthy(len(pool))))) {
        return false;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Send 1 card from your hand or field to the GY",
      });
      if (!(T(truthy(len(ts))))) {
        return false;
      }
      g.sendToGrave(ts[0], {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
}, { name: "Diabellstar the Black Witch" });
