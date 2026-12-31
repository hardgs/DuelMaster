// GENERATED from 74271714.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74271714, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    description: "At the start of your Main Phase 1: Banish 1 card from your hand; your opponent can banish 2 cards from their hand, if they do not, you apply this effect.",
    condition: (g) => {
      return (((g.phase === "main1") || (("main1" === "main1") && (g.phase === "main2"))) && g.isMyTurn);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Take 2 Fish monsters from your Deck and either banish both or send both to the G"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "both",
            where: "grave",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Fish and Bids" });
