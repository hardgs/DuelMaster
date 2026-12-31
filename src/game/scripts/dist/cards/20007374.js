// GENERATED from 20007374.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(20007374, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "If you have 5 or more Dragon-Type Synchro Monsters with different names in your Graveyard: Special Summon 1 \"Stardust Dragon\" from your Extra Deck (this is treated as a Synchro Summon), but banish it during the End Phase. Equip it with this card. While equipped, it gains ATK equal to the combined AT",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          race: "Dragon",
          kind: "monster",
          isSynchro: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Converging Wishes" });
