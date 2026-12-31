// GENERATED from 41867019.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(41867019, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If a Zombie Synchro Monster(s) is Special Summoned, except from the Extra Deck, even during the Damage Step: You can apply 1 of the following effects. You cannot apply that same effect of \"Mayakashi Mayhem\" for the rest of this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Draw 1 card.", "Set 1 \"Mayakashi\" Spell/Trap directly from your Deck, except \"Mayakashi Mayhem\".", "Send the 1 monster with the lowest ATK your opponent controls to the GY (your ch", "Inflict 800 damage to your opponent."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "setCard",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["mayakashi"],
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 4)) {
        await kit_op(g, {
          op: "damage",
          n: 800,
          who: "opponent",
        });
      }
    },
  });
}, { name: "Mayakashi Mayhem" });
