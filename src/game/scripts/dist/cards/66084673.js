// GENERATED from 66084673.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(66084673, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If a \"Fire Fist\" monster you control attacks or is attacked, during damage calculation (in either player's turn): You can send 1 face-up \"Fire Formation\" Spell/Trap Card you control and 1 \"Fire Fist\" monster from your hand to the Graveyard once per battle; your attacking/attacked monster gains ATK e",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "hand",
        n: 1,
        filter: {
          names: ["fire formation", "fire fist"],
          kind: "spelltrap",
          faceUp: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Brotherhood of the Fire Fist - Rhino" });
