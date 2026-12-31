// GENERATED from 3287359.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pick, kit_self_ok } from '../kit.js';

export default defineCard(3287359, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "link_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Link Summoned: You can take 2 \"Magical Musket\" cards from your hand and/or Deck, including a monster, Special Summon 1 of those monsters, and Set the other card to your opponent's field.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let $0;
      let pick = await kit_pick(g, {
        t: "search",
        who: "me",
        where: "deck",
        filter: {
          kind: "monster",
          excludeSelf: true,
        },
        n: {
          min: 1,
          max: 1,
        },
      }, "Choose a monster to Special Summon");
      $0 = pick;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const i = $i3 + 1; const h = $0[$i3];
        if ((g.freeMonsterZones(g.opponent) > 0)) {
          g.specialSummon(h, {
            player: g.opponent,
            position: "attack",
          });
        }
      }
    },
  });
}, { name: "Magical Musket Mastermind Caspar" });
