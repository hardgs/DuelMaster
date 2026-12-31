// GENERATED from 62314831.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62314831, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if a monster(s) you control is destroyed by battle or card effect, and sent to the GY or banished: You can activate 1 of these effects; ● Special Summon 1 of those monsters in Defense Position.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1 Tuner on the field gains ATK equal to half the original ATK of 1 of those mons", "Shuffle 1 of those monsters into the Deck, and if you do, draw 1 card.", "Shuffle this card into the Deck, and if you do, add 1 Field Spell from your GY t"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "shuffle",
        });
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "shuffle",
        });
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              kind: "spell",
              isFieldSpell: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "New World - Amritara" });
