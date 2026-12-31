// GENERATED from 84025439.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(84025439, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    description: "If this card is sent to the GY: You can Special Summon 3 \"Super Quantal Mech Beast\" Xyz Monsters with different names from your GY.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["super quantal mech beast"],
            race: "Beast",
            kind: "monster",
            isXyz: true,
          },
          n: {
            min: 3,
            max: 3,
          },
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "This card gains these effects, based on the number of materials with different names attached to it.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2+: Once per turn, during the Main Phase (Quick Effect): You can detach 1 materi", "4+: It is unaffected by card effects, except \"Super Quant\" cards.", "6+: Your opponent cannot add cards from the Deck to the hand by card effects."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "shuffle",
        });
      }
    },
  });
}, { name: "Super Quantal Mech King Great Magnus" });
