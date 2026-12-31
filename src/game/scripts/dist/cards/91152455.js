// GENERATED from 91152455.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(91152455, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Tribute 1 face-up monster that mentions \"Max Metalmorph\"; Special Summon 1 monster that cannot be Normal Summoned/Set and mentions \"Max Metalmorph\" from your Deck, ignoring its Summoning conditions, then you can equip this card to it with the following effect.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          names: ["max metalmorph"],
          kind: "monster",
          faceUp: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If the equipped monster would be destroyed by battle or card effect, you can sen"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Flame Coating Metalmorph" });
