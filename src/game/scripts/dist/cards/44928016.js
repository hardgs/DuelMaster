// GENERATED from 44928016.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(44928016, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is in your Graveyard: You can send 1 Plant-Type monster from your hand or face-up from your field to the Graveyard, except \"World Carrotweight Champion\"; Special Summon this card.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          race: "Plant",
          kind: "monster",
          faceUp: true,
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
}, { name: "World Carrotweight Champion" });
