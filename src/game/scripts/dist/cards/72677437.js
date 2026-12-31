// GENERATED from 72677437.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(72677437, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card is unaffected by \"Venom Swamp\".",
    props: ["indestructible_effect"],
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 500 ATK for each Reptile-Type monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (500 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            race: "Reptile",
            kind: "monster",
          },
        }, g)));
      },
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    description: "When this card is destroyed by battle and sent to the Graveyard: You can banish 1 other Reptile-Type monster from your Graveyard; Special Summon this card.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? (g.freeMonsterZones(g.player) > 0) : $0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          race: "Reptile",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Vennominon the King of Poisonous Snakes" });
