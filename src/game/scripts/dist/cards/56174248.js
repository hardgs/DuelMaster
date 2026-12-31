// GENERATED from 56174248.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(56174248, (c) => {
  c.ignition({
    range: ["grave"],
    description: "If this card is in your Graveyard: You can banish 3 \"Spellbook\" Spell Cards from your Graveyard; Special Summon this card from your Graveyard.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 3,
        filter: {
          names: ["spellbook"],
          kind: "spell",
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
}, { name: "Prophecy Destroyer" });
