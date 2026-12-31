// GENERATED from 82735249.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82735249, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time an effect of a \"Symphonic Warrior\" card is activated, place 1 Symphonic Counter on this card when that effect resolves. You can remove 3 Symphonic Counters from your field; add 1 \"Symphonic Warrior\" monster from your Deck to your hand. If you Normal or Special Summon a \"Symphonic Warrior\" ",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["symphonic warrior"],
            race: "Warrior",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["symphonic warrior", "symph amplifire"],
            race: "Warrior",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Generalprobe" });
