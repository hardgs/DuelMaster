// GENERATED from 58809685.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58809685, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "The monster in your center Main Monster Zone cannot be banished by your opponent's card effects. You can send 1 other Spell/Trap from your hand or field to the GY, then declare a Level from 1 to 4; Special Summon 1 \"Elfnote Seraphim Token\" (Plant/Tuner/FIRE/ATK 0/DEF 0) with the declared Level. Whil",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Elfnote Seraphim",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "FIRE",
      });
    },
  });
}, { name: "Elfnotes: Quatrain of Succession" });
