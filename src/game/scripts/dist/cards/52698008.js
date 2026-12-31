// GENERATED from 52698008.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay } from '../kit.js';

export default defineCard(52698008, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cyberse monsters this card points to cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Cyberse",
        kind: "monster",
      }, t, g);
    },
  });
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a monster(s) is Special Summoned to a zone(s) this card points to while you control this monster (except during the Damage Step): You can banish 1 Cyberse monster from your GY; add 1 Cyberse Tuner from your Deck to your hand.",
    condition: (g) => {
      return true;
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          race: "Cyberse",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            race: "Cyberse",
            isTuner: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Cyberse Wicckid" });
