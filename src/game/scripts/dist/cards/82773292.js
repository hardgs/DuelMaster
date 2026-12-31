// GENERATED from 82773292.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pick, kit_self_ok } from '../kit.js';

export default defineCard(82773292, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Normal or Special Summoned: You can take 2 \"Darklord\" monsters from your hand or Deck with different Levels, except \"Indulged Darklord\", Special Summon 1 of them to your opponent's field in Defense Position and add the other to your hand, also you cannot activate monster effects for ",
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
            position: "defense",
          });
        }
      }
    },
  });
}, { name: "Indulged Darklord" });
