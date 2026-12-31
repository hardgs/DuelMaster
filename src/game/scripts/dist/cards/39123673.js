// GENERATED from 39123673.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39123673, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Add 1 card that mentions \"Spell Counter\" in its effect text from your Deck or GY to your hand, except \"Spell Power Attainment\", then if you control a Level 7 or higher \"Endymion\" Monster Card, you can apply this effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Remove any number of Spell Counters from your field, and if you do, negate the e"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "cards",
            who: "opponent",
            where: "field",
            filter: {
              faceUp: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          prop: "negated_effects",
          dur: "permanent",
        });
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "target",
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
}, { name: "Spell Power Attainment" });
